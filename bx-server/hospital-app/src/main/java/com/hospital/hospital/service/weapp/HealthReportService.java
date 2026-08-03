package com.hospital.server.service.weapp;

import cn.hutool.core.date.DateField;
import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.io.FileUtil;
import com.hospital.server.config.FileConfig;
import com.hospital.server.core.Assert;
import com.hospital.server.core.IntHelper;
import com.hospital.server.feign.WrapperCloudFileRemoteService;
import com.hospital.server.feign.WrapperHisRemoteService;
import com.hospital.server.mapper.PatientMapper;
import com.hospital.server.model.Patient;
import com.hospital.server.model.vo.CloudFileReportVO;
import com.hospital.server.vo.*;
import io.gitee.chemors.secure.ext.annotations.Desensitization;
import org.apache.batik.apps.rasterizer.DestinationType;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.*;

@Service
public class HealthReportService {
    private static final Logger log = LoggerFactory.getLogger(HealthReportService.class);

    @Autowired
    private WrapperHisRemoteService hisRemoteService;

    @Autowired
    private PatientMapper patientMapper;

    @Resource
    private PatientService patientService;

    @Autowired
    private WrapperCloudFileRemoteService cloudFileRemoteService;

    /**
     * 查询体检报告列表，按报告状态尝试生成本地 PDF 缓存。
     */
    @Desensitization
    public Map<String, Object> getHealthReportList(Integer userId, Integer patientId) {
        Patient patient = null;
        if (IntHelper.isNull(patientId)) {
            patient = this.patientService.selectSuperDefault(userId);
            if (Objects.nonNull(patient)) {
                patientId = patient.getId();
            }
        }
        if (Objects.isNull(patient) && IntHelper.nonNull(patientId)) {
            patient = this.patientMapper.selectById(patientId);
            Assert.notNull(patient, "就诊人信息未找到");
            Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到2");
        }
        Map<String, Object> rt = new HashMap<>();
        if (Objects.isNull(patient)) {
            rt.put("list", new ArrayList());
            rt.put("patient", null);
            return rt;
        }
        ReqHisExamReportVo vo = new ReqHisExamReportVo();
        vo.setBeginDate(DateUtil.format(DateUtil.offset(new Date(), DateField.YEAR, -5), DatePattern.PURE_DATE_FORMAT));
        vo.setEndDate(DateUtil.format(new Date(), DatePattern.PURE_DATE_FORMAT));
        vo.setCardNo(patient.getCardNo());
        List<RespHisExamReportVo> list = this.hisRemoteService.getPesRegList(vo);
        if (list != null && list.size() > 0) {
            for (RespHisExamReportVo reportVo : list) {
                reportVo.setPafPath(saveExamReportPdf(reportVo));
                if ("0".equals(reportVo.getStatus())) {
                    reportVo.setStatus("未体检");
                }
                if ("1".equals(reportVo.getStatus())) {
                    reportVo.setStatus("已体检");
                }
                if ("2".equals(reportVo.getStatus())) {
                    reportVo.setStatus("已取消");
                }
            }
        }
        rt.put("list", list);
        rt.put("patient", patient);
        return rt;
    }

    private String saveExamReportPdf(RespHisExamReportVo reportVo) {
        try {
            log.info("准备保存体检报告PDF，status:{}", reportVo.getStatus());
            if (!"1".equals(reportVo.getStatus())) {
                return null;
            }
            String basePath = FileConfig.getUploadPath();
            String fileName = "/pdf/" + reportVo.getRegisterNumber() + DestinationType.PDF_EXTENSION;
            String filePath = basePath + fileName;
            boolean fileExists = FileUtil.exist(filePath);
            log.info("体检报告PDF本地缓存检查完成，exists:{}", Boolean.valueOf(fileExists));
            if (fileExists) {
                return fileName;
            }
            ReqHisExamReportPdfVo pdfVo = new ReqHisExamReportPdfVo();
            pdfVo.setName(reportVo.getName());
            pdfVo.setRegisterId(reportVo.getRegisterId());
            pdfVo.setRegisterNumber(reportVo.getRegisterNumber());
            RespHisExamReportPdfVo reportPdf = this.hisRemoteService.getPesReportPdf(pdfVo);
            if (reportPdf != null) {
                if (!FileUtil.exist(filePath)) {
                    FileUtil.writeBytes(reportPdf.getFileStream(), filePath);
                }
                return fileName;
            }
            return null;
        } catch (Exception ex) {
            log.error("保存体检报告PDF异常，status:{}", reportVo == null ? null : reportVo.getStatus(), ex);
            return null;
        }
    }

    public List<CloudFileReportVO> getCheckReportList(Integer userId, Integer patientId) {
        Patient patient = null;
        if (IntHelper.isNull(patientId)) {
            patient = this.patientMapper.selectDefault(userId);
            if (Objects.nonNull(patient)) {
                patientId = patient.getId();
            }
        }
        if (Objects.isNull(patient) && IntHelper.nonNull(patientId)) {
            patient = this.patientMapper.selectById(patientId);
            Assert.notNull(patient, "就诊人信息未找到");
            Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到2");
        }
        List<GlobalStudyVo> resultList = this.cloudFileRemoteService.getByIDCard(patient.getCardNo());
        List<CloudFileReportVO> reportVOList = new ArrayList<>();
        if (resultList != null && resultList.size() > 0) {
            for (GlobalStudyVo vo : resultList) {
                CloudFileReportVO reportVO = new CloudFileReportVO();
                reportVO.setPatientName(patient.getName());
                reportVO.setPatientPhone(patient.getMobile());
                reportVO.setStatus(vo.getSTATUS());
                reportVO.setContentOne(vo.getCONTENTONE());
                reportVO.setContentTwo(vo.getCONTENTTWO());
                reportVO.setContentThree(vo.getCONTENTTHREE());
                reportVO.setStudyInsUID(vo.getSTUDY_INS_UID());
                reportVOList.add(reportVO);
            }
        }
        return reportVOList;
    }
}
