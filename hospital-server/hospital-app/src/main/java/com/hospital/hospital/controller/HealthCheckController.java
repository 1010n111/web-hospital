package com.hospital.server.controller;

import com.hospital.server.config.security.User;
import com.hospital.server.config.servlet.RequestHelper;
import com.hospital.server.config.servlet.ResponseHelper;
import com.hospital.server.core.SecurityUtils;
import com.hospital.server.model.vo.CloudFileReportVO;
import com.hospital.server.service.weapp.HealthReportService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

@RequestMapping({"/api/health"})
@RestController
public class HealthCheckController {
    private static final Logger log = LoggerFactory.getLogger(HealthCheckController.class);

    @Autowired
    private HealthReportService healthReportService;

    /**
     * 查询体检报告列表。
     */
    @RequestMapping({"/getCheckReportList"})
    public Object getCheckReportList(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer patientId = request.getInteger("patientId", null);
        log.info("请求/api/health/getCheckReportList，userId:{}，patientId:{}", userId, patientId);
        Map<String, Object> data = this.healthReportService.getHealthReportList(userId, patientId);
        log.info("体检报告列表查询完成，userId:{}，patientId:{}", userId, patientId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询云端体检报告列表。
     */
    @RequestMapping({"/getClouldCheckReportList"})
    public Object getClouldCheckReportList(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer patientId = request.getInteger("patientId", null);
        log.info("请求/api/health/getClouldCheckReportList，userId:{}，patientId:{}", userId, patientId);
        List<CloudFileReportVO> data = this.healthReportService.getCheckReportList(userId, patientId);
        log.info("云端体检报告列表查询完成，userId:{}，patientId:{}", userId, patientId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 获取云报告跳转地址。
     */
    @RequestMapping({"/redirectViewNa"})
    public Object redirectViewNa(RequestHelper request) {
        Integer studyInsUID = request.getInteger("studyInsUID", null);
        log.info("请求/api/health/redirectViewNa，studyInsUID:{}", studyInsUID);
        String url = "http://YOUR_CLOUD_HOST:9001/Home/ViewNav?Id=" + studyInsUID;
        return ResponseHelper.succeed().data(url);
    }
}
