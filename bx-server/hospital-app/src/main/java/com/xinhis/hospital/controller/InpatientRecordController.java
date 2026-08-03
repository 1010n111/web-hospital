package com.xinhis.hospital.controller;

import com.xinhis.hospital.config.security.User;
import com.xinhis.hospital.config.servlet.RequestHelper;
import com.xinhis.hospital.config.servlet.ResponseHelper;
import com.xinhis.hospital.core.SecurityUtils;
import com.xinhis.hospital.service.weapp.InpatientRecordService;
import com.xinhis.hospital.vo.app.InpatientRecordControllerVO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
public class InpatientRecordController {
    private static final Logger log = LoggerFactory.getLogger(InpatientRecordController.class);
    private final InpatientRecordService inpatientRecordService;

    public InpatientRecordController(InpatientRecordService inpatientRecordService) {
        this.inpatientRecordService = inpatientRecordService;
    }

    /**
     * 创建住院缴费订单。
     */
    @PostMapping({"/api/inpatient_record/payment"})
    public Object payment(@RequestBody InpatientRecordControllerVO.PaymentReq dto, RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        String ipAddress = request.getIpAddress();
        String openid = user.getOpenid();
        String typeId = user.getTypeId();
        log.info("请求/api/inpatient_record/payment，userId:{}，typeId:{}", userId, typeId);
        InpatientRecordControllerVO.PaymentRes res = this.inpatientRecordService.payment(userId, dto, ipAddress, openid, typeId);
        log.info("住院缴费订单创建完成，userId:{}", userId);
        return ResponseHelper.succeed().data(res);
    }

    /**
     * 查询住院记录列表。
     */
    @GetMapping({"/api/inpatient_record/list"})
    public Object list(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer patientId = request.getInteger("patientId", null);
        log.info("请求/api/inpatient_record/list，userId:{}，patientId:{}", userId, patientId);
        Map<String, Object> data = this.inpatientRecordService.listData(userId, patientId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询住院记录详情。
     */
    @GetMapping({"/api/inpatient_record/detail"})
    public Object detail(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer patientId = request.getInteger("patientId", null);
        log.info("请求/api/inpatient_record/detail，userId:{}，patientId:{}", userId, patientId);
        Map<String, Object> data = this.inpatientRecordService.detail(userId, patientId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询住院费用明细。
     */
    @GetMapping({"/api/inpatient_record/feeRecord"})
    public Object feeRecord(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer patientId = request.getInteger("patientId", null);
        String beginDate = request.getString("beginDate", null);
        String endDate = request.getString("endDate", null);
        log.info("请求/api/inpatient_record/feeRecord，userId:{}，patientId:{}，beginDate:{}，endDate:{}", userId, patientId, beginDate, endDate);
        Map<String, Object> data = this.inpatientRecordService.feeRecord(userId, patientId, beginDate, endDate);
        return ResponseHelper.succeed().data(data);
    }
}
