package com.hospital.server.controller;

import com.hospital.server.config.security.User;
import com.hospital.server.config.servlet.RequestHelper;
import com.hospital.server.config.servlet.ResponseHelper;
import com.hospital.server.core.SecurityUtils;
import com.hospital.server.service.weapp.TestResultService;
import com.hospital.server.vo.RespHisRisDetailVo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Map;

@RestController
public class TestResultController {
    private static final Logger log = LoggerFactory.getLogger(TestResultController.class);
    private final TestResultService testResultService;

    public TestResultController(TestResultService testResultService) {
        this.testResultService = testResultService;
    }

    /**
     * 查询检验报告列表。
     */
    @GetMapping({"/api/test_result/list"})
    public Object list(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer patientId = request.getInteger("patientId", null);
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        Date dateFrom = request.getDate("dateFrom", dateFormat, null);
        Date dateThru = request.getDate("dateThru", dateFormat, null);
        Integer patientFrom = request.getInteger("patientFrom", 0);
        log.info("请求/api/test_result/list，userId:{}，patientId:{}，patientFrom:{}", userId, patientId, patientFrom);
        Map<String, Object> data = this.testResultService.list(userId, patientId, dateFrom, dateThru, patientFrom);
        log.info("检验报告列表查询完成，userId:{}，patientId:{}", userId, patientId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询检验报告详情。
     */
    @GetMapping({"/api/test_result/detail"})
    public Object detail(RequestHelper request) {
        String checkId = request.getString("checkId", null);
        log.info("请求/api/test_result/detail，checkId:{}", checkId);
        List<RespHisRisDetailVo> data = this.testResultService.detail(checkId);
        log.info("检验报告详情查询完成，checkId:{}", checkId);
        return ResponseHelper.succeed().data(data);
    }
}
