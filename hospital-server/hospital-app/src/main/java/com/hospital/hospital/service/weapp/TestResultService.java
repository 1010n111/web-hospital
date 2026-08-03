package com.hospital.server.service.weapp;

import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUtil;
import com.hospital.server.core.Assert;
import com.hospital.server.core.IntHelper;
import com.hospital.server.feign.WrapperHisRemoteService;
import com.hospital.server.mapper.PatientMapper;
import com.hospital.server.model.Patient;
import com.hospital.server.vo.ReqHisRisDetailVo;
import com.hospital.server.vo.ReqHisRisResultVo;
import com.hospital.server.vo.RespHisRisDetailVo;
import com.hospital.server.vo.RespHisRisResultVo;
import io.gitee.chemors.secure.ext.annotations.Desensitization;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class TestResultService {
    private static final Logger log = LoggerFactory.getLogger(TestResultService.class);
    private final PatientMapper patientMapper;
    private final WrapperHisRemoteService wrapperHisRemoteService;

    public TestResultService(PatientMapper patientMapper, WrapperHisRemoteService wrapperHisRemoteService) {
        this.patientMapper = patientMapper;
        this.wrapperHisRemoteService = wrapperHisRemoteService;
    }

    /**
     * 查询检查结果列表，返回患者信息前由脱敏组件处理。
     */
    @Desensitization
    public Map<String, Object> list(Integer userId, Integer patientId, Date dateFrom, Date dateThru, Integer patientFrom) {
        Patient patient;
        Date dateFrom2;
        Date dateThru2;
        if (IntHelper.nonNull(patientId)) {
            patient = this.patientMapper.selectById(patientId);
            Assert.notNull(patient, "就诊人信息未找到");
            Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到[2]");
        } else {
            patient = this.patientMapper.selectDefault(userId);
        }
        if (Objects.isNull(patient)) {
            Map<String, Object> rt = new HashMap<>();
            rt.put("list", new ArrayList());
            rt.put("patient", null);
            return rt;
        }
        if (Objects.isNull(dateFrom)) {
            dateFrom2 = DateUtil.beginOfDay(new Date());
        } else {
            dateFrom2 = DateUtil.beginOfDay(dateFrom);
        }
        if (Objects.isNull(dateThru)) {
            dateThru2 = DateUtil.endOfDay(new Date());
        } else {
            dateThru2 = DateUtil.endOfDay(dateThru);
        }
        if (Objects.isNull(patientFrom)) {
            patientFrom = 0;
        }
        ReqHisRisResultVo params = new ReqHisRisResultVo();
        params.setCardNo(patient.getCardNo());
        params.setBeginDate(DateUtil.format(dateFrom2, DatePattern.PURE_DATE_PATTERN));
        params.setEndDate(DateUtil.format(dateThru2, DatePattern.PURE_DATE_PATTERN));
        params.setPatientFrom(patientFrom);
        List<RespHisRisResultVo> list = new ArrayList<>();
        try {
            list = this.wrapperHisRemoteService.getRisInfoResults(params);
        } catch (Exception e) {
            log.warn("检查结果列表查询HIS异常，userId:{}，patientId:{}，patientFrom:{}", userId, patientId, patientFrom, e);
        }
        Map<String, Object> rt2 = new HashMap<>();
        rt2.put("list", list);
        rt2.put("patient", patient);
        return rt2;
    }

    /**
     * 查询单次检查结果详情，异常时保持原有空详情返回行为。
     */
    public List<RespHisRisDetailVo> detail(String checkId) {
        Assert.notNull(checkId, "缺少参数内容");
        ReqHisRisDetailVo params = new ReqHisRisDetailVo();
        params.setCheckId(checkId);
        RespHisRisDetailVo detail = null;
        try {
            detail = this.wrapperHisRemoteService.getRisDetail(params);
        } catch (Exception e) {
            log.warn("检查结果详情查询HIS异常", e);
        }
        return Collections.singletonList(detail);
    }
}
