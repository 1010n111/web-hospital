package com.hospital.server.service.weapp;

import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUtil;
import com.hospital.server.core.Assert;
import com.hospital.server.core.IntHelper;
import com.hospital.server.feign.WrapperHisRemoteService;
import com.hospital.server.mapper.PatientMapper;
import com.hospital.server.model.Patient;
import com.hospital.server.vo.ReqHisSurveyDetailVo;
import com.hospital.server.vo.ReqHisSurveyVo;
import com.hospital.server.vo.RespHisSurveyDetailVo;
import com.hospital.server.vo.RespHisSurveyVo;
import io.gitee.chemors.secure.ext.annotations.Desensitization;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class CheckResultService {
    private static final Logger log = LoggerFactory.getLogger(CheckResultService.class);
    private final PatientMapper patientMapper;
    private final WrapperHisRemoteService wrapperHisRemoteService;

    public CheckResultService(PatientMapper patientMapper, WrapperHisRemoteService wrapperHisRemoteService) {
        this.patientMapper = patientMapper;
        this.wrapperHisRemoteService = wrapperHisRemoteService;
    }

    /**
     * 查询检验结果列表，返回患者信息前由脱敏组件处理。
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
            rt.put("list", new ArrayList<>());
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
        ReqHisSurveyVo params = new ReqHisSurveyVo();
        params.setCardNo(patient.getCardNo());
        params.setBeginDate(DateUtil.format(dateFrom2, DatePattern.PURE_DATE_PATTERN));
        params.setEndDate(DateUtil.format(dateThru2, DatePattern.PURE_DATE_PATTERN));
        params.setPatientFrom(patientFrom);
        List<RespHisSurveyVo> list = new ArrayList<>();
        try {
            list = this.wrapperHisRemoteService.getLisResultsInfos(params);
        } catch (Exception e) {
            log.warn("检验结果列表查询HIS异常，userId:{}，patientId:{}，patientFrom:{}", userId, patientId, patientFrom, e);
        }
        Map<String, Object> rt2 = new HashMap<>();
        rt2.put("list", list);
        rt2.put("patient", patient);
        return rt2;
    }

    /**
     * 查询单次检验结果详情，异常时返回空列表保持原有容错行为。
     */
    public List<RespHisSurveyDetailVo> detail(String inspectId) {
        Assert.notNull(inspectId, "缺少参数内容");
        ReqHisSurveyDetailVo params = new ReqHisSurveyDetailVo();
        params.setInspectId(inspectId);
        List<RespHisSurveyDetailVo> list = new ArrayList<>();
        try {
            list = this.wrapperHisRemoteService.getLisInfos(params);
        } catch (Exception e) {
            log.warn("检验结果详情查询HIS异常", e);
        }
        return list;
    }
}
