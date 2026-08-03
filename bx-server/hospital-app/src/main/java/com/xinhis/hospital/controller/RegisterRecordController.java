package com.xinhis.hospital.controller;

import com.xinhis.hospital.config.security.User;
import com.xinhis.hospital.config.servlet.RequestHelper;
import com.xinhis.hospital.config.servlet.ResponseHelper;
import com.xinhis.hospital.core.SecurityUtils;
import com.xinhis.hospital.model.PayRecord;
import com.xinhis.hospital.service.weapp.RegisterRecordService;
import com.xinhis.hospital.vo.app.RegisterRecordControllerVO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

@RestController
public class RegisterRecordController {
    private static final Logger log = LoggerFactory.getLogger(RegisterRecordController.class);
    private final RegisterRecordService registerRecordService;

    public RegisterRecordController(RegisterRecordService registerRecordService) {
        this.registerRecordService = registerRecordService;
    }

    /**
     * 查询挂号记录列表。
     */
    @GetMapping({"/api/register_record/list"})
    public Object list(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer patientId = request.getInteger("patientId", null);
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        Date dateFrom = request.getDate("dateFrom", dateFormat, null);
        Date dateThru = request.getDate("dateThru", dateFormat, null);
        Integer patientFrom = request.getInteger("patientFrom", 0);
        log.info("请求/api/register_record/list，userId:{}，patientId:{}，patientFrom:{}", userId, patientId, patientFrom);
        Map<String, Object> data = this.registerRecordService.list(userId, dateFrom, dateThru, patientFrom, patientId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询挂号前置确认信息。
     */
    @GetMapping({"/api/register_record/pre"})
    public Object pre(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer scheduleDetailId = request.getInteger("scheduleDetailId", null);
        Integer patientId = request.getInteger("patientId", null);
        log.info("请求/api/register_record/pre，userId:{}，scheduleDetailId:{}，patientId:{}", userId, scheduleDetailId, patientId);
        RegisterRecordControllerVO.PreRes data = this.registerRecordService.pre(userId, scheduleDetailId, patientId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 创建挂号订单。
     */
    @PostMapping({"/api/register_record/create"})
    public Object create(@RequestBody RegisterRecordControllerVO.CreateReq dto, RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        String openid = user.getOpenid();
        String typeId = user.getTypeId();
        String ipAddress = request.getIpAddress();
        log.info("请求/api/register_record/create，userId:{}，typeId:{}", userId, typeId);
        RegisterRecordControllerVO.CreateRes data = this.registerRecordService.create(userId, openid, typeId, dto, ipAddress);
        log.info("挂号订单创建完成，userId:{}", userId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 重新发起挂号支付。
     */
    @GetMapping({"/api/register_record/repay"})
    public Object repay(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        String typeId = user.getTypeId();
        String openid = user.getOpenid();
        Integer userId = user.getUserId();
        Integer registerRecordId = request.getInteger("registerRecordId", null);
        log.info("请求/api/register_record/repay，userId:{}，registerRecordId:{}", userId, registerRecordId);
        RegisterRecordControllerVO.RepayRes data = this.registerRecordService.repay(userId, typeId, registerRecordId, openid, request.getIpAddress());
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 发起挂号退款。
     */
    @GetMapping({"/api/register_record/refund"})
    public Object refund(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer registerRecordId = request.getInteger("registerRecordId", null);
        log.info("请求/api/register_record/refund，userId:{}，registerRecordId:{}", userId, registerRecordId);
        this.registerRecordService.refund(userId, registerRecordId);
        log.info("挂号退款申请完成，userId:{}，registerRecordId:{}", userId, registerRecordId);
        return ResponseHelper.succeed();
    }

    /**
     * 查询挂号记录详情。
     */
    @GetMapping({"/api/register_record/detail"})
    public Object detail(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer registerRecordId = request.getInteger("registerRecordId", null);
        log.info("请求/api/register_record/detail，userId:{}，registerRecordId:{}", userId, registerRecordId);
        RegisterRecordControllerVO.DetailRes detail = this.registerRecordService.detail(userId, registerRecordId);
        return ResponseHelper.succeed().data(detail);
    }

    /**
     * 查询挂号导航信息。
     */
    @GetMapping({"/api/register_record/getNaviInfo"})
    public Object getNaviInfo(RequestHelper request) {
        Integer registerId = request.getInteger("registerId", null);
        log.info("请求/api/register_record/getNaviInfo，registerId:{}", registerId);
        String navMessage = this.registerRecordService.getNaviInfo(registerId);
        HashMap map = new HashMap();
        map.put("message", navMessage);
        return ResponseHelper.succeed().data(map);
    }

    /**
     * 查询挂号支付订单详情。
     */
    @GetMapping({"/api/register_record/getPayOrderDetail"})
    public Object getPayOrderDetail(RequestHelper request) {
        Integer registerId = request.getInteger("registerRecordId", null);
        log.info("请求/api/register_record/getPayOrderDetail，registerRecordId:{}", registerId);
        PayRecord payRecord = this.registerRecordService.getRegisterPaymentDetail(registerId);
        return ResponseHelper.succeed().data(payRecord);
    }
}
