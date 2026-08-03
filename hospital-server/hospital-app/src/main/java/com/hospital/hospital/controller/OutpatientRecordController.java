package com.hospital.server.controller;

import com.hospital.server.config.security.User;
import com.hospital.server.config.servlet.RequestHelper;
import com.hospital.server.config.servlet.ResponseHelper;
import com.hospital.server.core.SecurityUtils;
import com.hospital.server.model.PayRecord;
import com.hospital.server.service.weapp.OutpatientRecordService;
import com.hospital.server.vo.app.OutpatientRecordControllerVO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Map;

@RestController
public class OutpatientRecordController {
    private static final Logger log = LoggerFactory.getLogger(OutpatientRecordController.class);
    private final OutpatientRecordService outpatientRecordService;

    public OutpatientRecordController(OutpatientRecordService outpatientRecordService) {
        this.outpatientRecordService = outpatientRecordService;
    }

    /**
     * 查询门诊记录列表。
     */
    @GetMapping({"/api/outpatient_record/list"})
    public Object list(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer patientId = request.getInteger("patientId", null);
        log.info("请求/api/outpatient_record/list，userId:{}，patientId:{}", user.getUserId(), patientId);
        Map<String, Object> data = this.outpatientRecordService.list(user.getUserId(), patientId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询门诊待缴费列表。
     */
    @GetMapping({"/api/outpatient_record/payment_list"})
    public Object paymentList(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer patientId = request.getInteger("patientId", null);
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        Date dateFrom = request.getDate("dateFrom", dateFormat, null);
        Date dateThru = request.getDate("dateThru", dateFormat, null);
        Integer patientFrom = request.getInteger("patientFrom", 0);
        log.info("请求/api/outpatient_record/payment_list，userId:{}，patientId:{}，patientFrom:{}", user.getUserId(), patientId, patientFrom);
        Map<String, Object> data = this.outpatientRecordService.paymentList(user.getUserId(), patientId, dateFrom, dateThru, patientFrom);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询门诊记录详情。
     */
    @GetMapping({"/api/outpatient_record/detail"})
    public Object detail(RequestHelper request) {
        String registerId = request.getString("registerId", null);
        log.info("请求/api/outpatient_record/detail，registerId:{}", registerId);
        return ResponseHelper.succeed().data(this.outpatientRecordService.detail(registerId));
    }

    /**
     * 创建门诊缴费订单。
     */
    @GetMapping({"/api/outpatient_record/payment"})
    public Object payment(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        log.info("请求/api/outpatient_record/payment接口");
        String registerId = request.getString("registerId", null);
        log.info("入参registerId==>{}", registerId);
        Integer patientId = request.getInteger("patientId", null);
        log.info("patientId==>{}", patientId);
        String feeFillDate = request.getString("feeBillDate", null);
        String deptName = request.getString("deptName", null);
        String doctorName = request.getString("doctorName", null);
        String uldLatlnt = request.getString("uldLatlnt", null);
        Boolean isAliInsurancePay = request.getBoolean("isAliInsurancePay", false);
        log.info("isAliInsurancePay==>{}", isAliInsurancePay);
        String medialAuthId = request.getString("medialAuthId", null);
        String typeId = user.getTypeId();
        String openid = user.getOpenid();
        String ipAddress = request.getIpAddress();
        log.info("门诊缴费订单参数，userId:{}，typeId:{}，hasMedialAuthId:{}，hasLocation:{}", user.getUserId(), typeId, Boolean.valueOf(medialAuthId != null), Boolean.valueOf(uldLatlnt != null));
        OutpatientRecordControllerVO.PaymentRes data = this.outpatientRecordService.paymentNew(user.getUserId(), registerId, patientId, feeFillDate, ipAddress, deptName, doctorName, typeId, openid, isAliInsurancePay, medialAuthId, uldLatlnt);
        log.info("接口/api/outpatient_record/payment处理完成，userId:{}，patientId:{}，registerId:{}", user.getUserId(), patientId, registerId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询门诊支付订单详情。
     */
    @GetMapping({"/api/outpatient_record/getPayOrderDetail"})
    public Object getPayOrderDetail(RequestHelper request) {
        String registerId = request.getString("registerId", null);
        log.info("请求/api/outpatient_record/getPayOrderDetail，registerId:{}", registerId);
        PayRecord payRecord = this.outpatientRecordService.getOutpatientPaymentDetail(registerId);
        return ResponseHelper.succeed().data(payRecord);
    }
}
