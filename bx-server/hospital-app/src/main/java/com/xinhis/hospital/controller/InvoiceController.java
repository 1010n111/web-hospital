package com.xinhis.hospital.controller;

import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.service.InvoiceService;
import com.xinhis.hospital.vo.ReqHisInvoiceListVo;
import com.xinhis.hospital.vo.ReqHisInvoiceVo;
import com.xinhis.hospital.vo.RespHisInvoiceListVo;
import com.xinhis.hospital.vo.RespHisInvoiceVo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;

@RequestMapping({"/api/invoice"})
@RestController
public class InvoiceController {
    private static final Logger log = LoggerFactory.getLogger(InvoiceController.class);

    @Autowired
    private InvoiceService invoiceService;

    /**
     * 查询电子发票列表。
     */
    @PostMapping({"/list"})
    public TableDataInfo<RespHisInvoiceListVo> getInvoiceList(@RequestBody ReqHisInvoiceListVo reqHisInvoiceListVo) {
        log.info("请求/api/invoice/list");
        TableDataInfo<RespHisInvoiceListVo> data = this.invoiceService.getInvoiceList(reqHisInvoiceListVo);
        log.info("电子发票列表查询完成");
        return data;
    }

    /**
     * 查询电子发票详情文件。
     */
    @GetMapping({"/detail/{checkoutId}"})
    public ResponseEntity<?> getInvoiceDetail(@PathVariable("checkoutId") String checkoutId) throws IOException {
        log.info("请求/api/invoice/detail/{{checkoutId}}，checkoutId:{}", checkoutId);
        ReqHisInvoiceVo reqHisInvoiceVo = new ReqHisInvoiceVo();
        reqHisInvoiceVo.setCheckoutId(checkoutId);
        return this.invoiceService.getInvoiceDetail(reqHisInvoiceVo);
    }

    /**
     * 查询电子发票详情原始数据。
     */
    @PostMapping({"/detail/raw"})
    public RespHisInvoiceVo getInvoiceDetailRaw(@RequestBody ReqHisInvoiceVo reqHisInvoiceVo) {
        log.info("请求/api/invoice/detail/raw");
        RespHisInvoiceVo data = this.invoiceService.getInvoiceDetailRaw(reqHisInvoiceVo);
        log.info("电子发票详情原始数据查询完成");
        return data;
    }
}
