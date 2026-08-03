package com.xinhis.hospital.controller;

import com.xinhis.hospital.config.security.User;
import com.xinhis.hospital.config.servlet.RequestHelper;
import com.xinhis.hospital.config.servlet.ResponseHelper;
import com.xinhis.hospital.core.SecurityUtils;
import com.xinhis.hospital.service.weapp.CheckResultService;
import com.xinhis.hospital.vo.RespHisSurveyDetailVo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Map;

@RestController
public class CheckResultController {
    private static final Logger log = LoggerFactory.getLogger(CheckResultController.class);
    private final CheckResultService checkResultService;

    public CheckResultController(CheckResultService checkResultService) {
        this.checkResultService = checkResultService;
    }

    /**
     * 查询检查报告列表。
     */
    @GetMapping({"/api/check_result/list"})
    public Object list(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer patientId = request.getInteger("patientId", null);
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        Date dateFrom = request.getDate("dateFrom", dateFormat, null);
        Date dateThru = request.getDate("dateThru", dateFormat, null);
        Integer patientFrom = request.getInteger("patientFrom", 0);
        log.info("请求/api/check_result/list，userId:{}，patientId:{}，patientFrom:{}", userId, patientId, patientFrom);
        Map<String, Object> data = this.checkResultService.list(userId, patientId, dateFrom, dateThru, patientFrom);
        log.info("检查报告列表查询完成，userId:{}，patientId:{}", userId, patientId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询检查报告详情。
     */
    @GetMapping({"/api/check_result/detail"})
    public Object detail(RequestHelper request) {
        String inspectId = request.getString("inspectId", null);
        log.info("请求/api/check_result/detail，inspectId:{}", inspectId);
        List<RespHisSurveyDetailVo> data = this.checkResultService.detail(inspectId);
        log.info("检查报告详情查询完成，inspectId:{}", inspectId);
        return ResponseHelper.succeed().data(data);
    }
}
