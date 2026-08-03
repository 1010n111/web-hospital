package com.xinhis.hospital.controller;

import com.xinhis.hospital.config.security.User;
import com.xinhis.hospital.config.servlet.RequestHelper;
import com.xinhis.hospital.config.servlet.ResponseHelper;
import com.xinhis.hospital.core.SecurityUtils;
import com.xinhis.hospital.model.CovidTestRecord;
import com.xinhis.hospital.service.weapp.TestCovid19Service;
import com.xinhis.hospital.vo.app.TestCovid19ControllerVO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Map;

@RestController
public class TestCovid19Controller {
    private static final Logger log = LoggerFactory.getLogger(TestCovid19Controller.class);

    @Resource
    private TestCovid19Service testCovid19Service;

    /**
     * 查询核酸检测类型。
     */
    @PostMapping({"/api/covid19/test_type"})
    public Object getCovid19TestType(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer patientId = request.getInteger("patientId", null);
        log.info("请求/api/covid19/test_type，userId:{}，patientId:{}", userId, patientId);
        Map<String, Object> data = this.testCovid19Service.getCovid19TestType(userId, patientId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 创建核酸检测缴费订单。
     */
    @PostMapping({"/api/covid19_test/payment"})
    public Object payCovid19Test(@RequestBody TestCovid19ControllerVO.CreateReq dto, RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        String openid = user.getOpenid();
        String typeId = user.getTypeId();
        String ipAddress = request.getIpAddress();
        log.info("请求/api/covid19_test/payment，userId:{}，typeId:{}", userId, typeId);
        TestCovid19ControllerVO.PaymentRes data = this.testCovid19Service.create(userId, openid, typeId, dto, ipAddress);
        log.info("核酸检测缴费订单创建完成，userId:{}", userId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询核酸检测结果列表。
     */
    @GetMapping({"/api/covid19_test/result/list"})
    public Object getCovid19ResultsInfos(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer patientId = request.getInteger("patientId", null);
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        Date beginDate = request.getDate("beginDate", dateFormat, null);
        Date endDate = request.getDate("endDate", dateFormat, null);
        log.info("请求/api/covid19_test/result/list，userId:{}，patientId:{}", userId, patientId);
        Map<String, Object> data = this.testCovid19Service.getCovid19ResultsInfos(userId, patientId, beginDate, endDate);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询核酸检测订单列表。
     */
    @GetMapping({"/api/covid19_test/order/list"})
    public Object list(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer patientId = request.getInteger("patientId", null);
        log.info("请求/api/covid19_test/order/list，userId:{}，patientId:{}", userId, patientId);
        Map<String, Object> data = this.testCovid19Service.getCovidOrderList(userId, patientId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询核酸检测订单详情。
     */
    @GetMapping({"/api/covid19_test/order/detail"})
    public Object getCovidOrderDetail(@RequestParam("orderId") String orderId) {
        log.info("请求/api/covid19_test/order/detail，orderId:{}", orderId);
        TestCovid19ControllerVO.CovidOrderRes data = this.testCovid19Service.getCovidOrderDetail(orderId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 创建免费核酸检测订单。
     */
    @PostMapping({"/api/covid19_test/order/registCovid19Order"})
    public Object registCovid19Order(@RequestBody TestCovid19ControllerVO.CreateReq dto, RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        String openid = user.getOpenid();
        String typeId = user.getTypeId();
        String ipAddress = request.getIpAddress();
        log.info("请求/api/covid19_test/order/registCovid19Order，userId:{}，typeId:{}", userId, typeId);
        CovidTestRecord record = this.testCovid19Service.createForFree(userId, openid, typeId, dto, ipAddress);
        log.info("免费核酸检测订单创建完成，userId:{}", userId);
        return ResponseHelper.succeed().data(record);
    }
}
