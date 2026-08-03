package com.hospital.server.service.impl;

import com.hospital.server.base.AjaxResult;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.feign.WrapperHisRemoteService;
import com.hospital.server.model.Patient;
import com.hospital.server.service.InvoiceService;
import com.hospital.server.service.weapp.PatientService;
import com.hospital.server.utils.PageUtils;
import com.hospital.server.vo.ReqHisInvoiceListVo;
import com.hospital.server.vo.ReqHisInvoiceVo;
import com.hospital.server.vo.RespHisInvoiceListVo;
import com.hospital.server.vo.RespHisInvoiceVo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Base64;
import java.util.List;
import java.util.UUID;

/**
 * 发票服务实现，负责组装就诊人信息并调用 HIS 发票接口。
 */
@Service
public class InvoiceServiceImpl implements InvoiceService {
    private static final Logger log = LoggerFactory.getLogger(InvoiceServiceImpl.class);

    @Autowired
    private WrapperHisRemoteService wrapperHisRemoteService;

    @Autowired
    private PatientService patientService;

    /**
     * 根据小程序用户绑定的就诊人查询 HIS 发票列表。
     */
    @Override // com.hospital.server.service.InvoiceService
    public TableDataInfo<RespHisInvoiceListVo> getInvoiceList(ReqHisInvoiceListVo reqHisInvoiceListVo) {
        String userId = reqHisInvoiceListVo.getUserId();
        log.info("查询发票列表开始，userId:{}", userId);
        if (userId == null || userId.isEmpty()) {
            log.warn("查询发票列表失败，用户ID为空");
            TableDataInfo<RespHisInvoiceListVo> rspData = new TableDataInfo<>();
            rspData.setCode(HttpStatus.BAD_REQUEST.value());
            rspData.setMsg("用户ID不能为空");
            return rspData;
        }
        Patient patient = this.patientService.getById(userId);
        if (patient == null) {
            log.warn("查询发票列表失败，就诊人不存在，userId:{}", userId);
            TableDataInfo<RespHisInvoiceListVo> rspData2 = new TableDataInfo<>();
            rspData2.setCode(HttpStatus.BAD_REQUEST.value());
            rspData2.setMsg("就诊人不存在！！");
            return rspData2;
        }
        // HIS 按身份证号查询发票，内部 userId 不需要传递给 HIS。
        reqHisInvoiceListVo.setIDCardNumber(patient.getCardNo());
        reqHisInvoiceListVo.setUserId(null);
        log.info("开始调用HIS发票列表接口，userId:{}，hasCardNo:{}", userId, patient.getCardNo() != null && !patient.getCardNo().isEmpty());
        List<RespHisInvoiceListVo> invoiceList = this.wrapperHisRemoteService.getHLGetInvoiceList(reqHisInvoiceListVo);
        log.info("HIS发票列表接口返回，userId:{}，count:{}", userId, invoiceList == null ? 0 : invoiceList.size());
        return PageUtils.buildDataInfo(invoiceList);
    }

    /**
     * 查询发票详情；PDF/PNG 类型直接返回可预览的二进制流。
     */
    @Override // com.hospital.server.service.InvoiceService
    public ResponseEntity<?> getInvoiceDetail(ReqHisInvoiceVo reqHisInvoiceVo) {
        log.info("查询发票详情开始");
        try {
            RespHisInvoiceVo invoiceDetail = this.wrapperHisRemoteService.getHLGetInvoice(reqHisInvoiceVo);
            if (invoiceDetail == null) {
                log.warn("查询发票详情失败，HIS返回为空");
                return ResponseEntity.badRequest().body(AjaxResult.error("获取发票内容失败"));
            }
            String invoiceType = invoiceDetail.getInvoiceType();
            log.info("HIS发票详情接口返回，invoiceType:{}", invoiceType);
            if ("pdf".equalsIgnoreCase(invoiceType) || "png".equalsIgnoreCase(invoiceType)) {
                if (invoiceDetail.getInvoiceData() == null || invoiceDetail.getInvoiceData().isEmpty()) {
                    log.warn("查询发票详情失败，发票数据为空，invoiceType:{}", invoiceType);
                    return ResponseEntity.badRequest().body(AjaxResult.error("发票数据为空"));
                }
                try {
                    // HIS 返回 Base64 文件内容，前端需要以 inline 方式直接预览。
                    byte[] decodedBytes = Base64.getDecoder().decode(invoiceDetail.getInvoiceData());
                    String ext = invoiceType.toLowerCase();
                    MediaType contentType = "pdf".equals(ext) ? MediaType.APPLICATION_PDF : MediaType.IMAGE_PNG;
                    String filename = UUID.randomUUID() + "." + ext;
                    HttpHeaders headers = new HttpHeaders();
                    headers.setContentType(contentType);
                    headers.setContentLength(decodedBytes.length);
                    headers.set("Content-Disposition", "inline; filename*=UTF-8''" + URLEncoder.encode(filename, StandardCharsets.UTF_8.toString()));
                    log.info("发票文件解析成功，invoiceType:{}，size:{}", invoiceType, decodedBytes.length);
                    return new ResponseEntity<>(decodedBytes, headers, HttpStatus.OK);
                } catch (Exception e) {
                    log.error("发票Base64解析失败，invoiceType:{}", invoiceType, e);
                    return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(AjaxResult.error("发票Base64解析失败：" + e.getMessage()));
                }
            }
            log.info("发票详情按普通数据返回，invoiceType:{}", invoiceType);
            return ResponseEntity.ok(AjaxResult.success(invoiceDetail));
        } catch (Exception e2) {
            log.error("查询发票详情异常", e2);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(AjaxResult.error("获取发票详情失败：" + e2.getMessage()));
        }
    }

    /**
     * 原样返回 HIS 发票详情，供内部业务复用。
     */
    @Override // com.hospital.server.service.InvoiceService
    public RespHisInvoiceVo getInvoiceDetailRaw(ReqHisInvoiceVo reqHisInvoiceVo) {
        log.info("查询原始发票详情开始");
        RespHisInvoiceVo invoiceDetail = this.wrapperHisRemoteService.getHLGetInvoice(reqHisInvoiceVo);
        log.info("查询原始发票详情完成，hasData:{}", invoiceDetail != null);
        return invoiceDetail;
    }
}
