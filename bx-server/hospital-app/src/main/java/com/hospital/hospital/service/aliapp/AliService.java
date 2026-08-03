package com.hospital.server.service.aliapp;

import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.StrUtil;
import cn.hutool.core.util.URLUtil;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import com.alipay.api.AlipayApiException;
import com.alipay.api.AlipayClient;
import com.alipay.api.domain.CommerceAppUploadRequestContent;
import com.alipay.api.domain.MedicalNationalPayAuthInfo;
import com.alipay.api.request.AlipayCommerceAppAuthUploadRequest;
import com.alipay.api.request.AlipaySystemOauthTokenRequest;
import com.alipay.api.response.AlipayCommerceAppAuthUploadResponse;
import com.alipay.api.response.AlipayCommerceMedicalAuthinfoAuthQueryResponse;
import com.alipay.api.response.AlipaySystemOauthTokenResponse;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.hospital.server.config.alipay.AlipayConfiguration;
import com.hospital.server.config.security.User;
import com.hospital.server.core.ServiceException;
import com.hospital.server.model.*;
import com.hospital.server.model.vo.AliMedicalAuthVO;
import com.hospital.server.service.aliapp.dto.UploadDepartmentDTO;
import com.hospital.server.service.weapp.DepartmentService;
import com.hospital.server.service.weapp.PatientService;
import org.apache.xalan.templates.Constants;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.io.UnsupportedEncodingException;
import java.math.RoundingMode;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Service
public class AliService {
    private static final Logger log = LoggerFactory.getLogger(AliService.class);

    @Resource
    @Lazy
    private AlipayClient alipayClient;

    @Resource
    private AlipayCommerceMedicalService alipayCommerceMedicalService;

    @Resource
    private AlipayCommerceMedicalRecordService recordService;

    @Resource
    private PatientService patientService;

    @Resource
    private DepartmentService departmentService;

    @Resource
    @Lazy
    private AlipayConfiguration alipayConfiguration;

    public AliMedicalAuthVO medicalAuth(String callUrl, User user) throws UnsupportedEncodingException {
        // 发起医保授权查询并落库授权信息。
        log.info("医保授权开始，userId={}", user.getUserId());
        String encodeUrl = URLEncoder.encode("&medialAuthId=0", "UTF-8");
        AlipayCommerceMedicalAuthinfoAuthQueryResponse response = this.alipayCommerceMedicalService.queryMedicalAuth(callUrl + encodeUrl, user);
        if (response == null) {
            log.warn("医保授权查询失败，userId={}", user.getUserId());
            throw new ServiceException("支付宝医保授权失败！", null);
        }
        AliMedicalAuthVO vo = new AliMedicalAuthVO();
        if (StrUtil.isEmpty(response.getData().getAuthNo())) {
            vo.setJump("1");
            vo.setAuthUrl(response.getData().getAuthUrl());
            log.info("医保授权需要跳转，userId={}", user.getUserId());
            return vo;
        }
        MedicalNationalPayAuthInfo authInfo = response.getData();
        AlipayCommerceMedicalRecord record = this.recordService.getLastRecordByUserId(user.getUserId());
        if (record == null) {
            record = new AlipayCommerceMedicalRecord();
        }
        record.setPayUserId(Long.toString(user.getUserId().intValue()));
        record.setPayAuthNo(authInfo.getPayAuthNo());
        record.setAuthNo(authInfo.getAuthNo());
        record.setMedicalCardId(authInfo.getMedicalCardId());
        record.setMedicalCardInstId(authInfo.getMedicalCardInstId());
        if (record.getId() == null) {
            this.recordService.save(record);
        } else {
            this.recordService.updateById(record);
        }
        vo.setMedialAuthId(record.getId());
        vo.setAuthId(Long.toString(record.getId().intValue()));
        vo.setAuthUrl(response.getData().getAuthUrl());
        vo.setJump("0");
        log.info("医保授权完成，userId={}, recordId={}, jump={}", user.getUserId(), record.getId(), vo.getJump());
        return vo;
    }

    public void sendRegisterMessage(PayRecord payRecord, RegisterRecord registerRecord, String openid, String sessionKey, String status) {
        // 组装挂号消息并提交支付宝异步上报。
        AlipayCommerceAppAuthUploadRequest request = new AlipayCommerceAppAuthUploadRequest();
        request.setServiceName("alipay.commerce.app.data");
        request.setTargetId(this.alipayConfiguration.getAppid());
        CommerceAppUploadRequestContent content = new CommerceAppUploadRequestContent();
        content.setTenantAppId(this.alipayConfiguration.getTenantAppId());
        content.setActivityId("upload_hospital_order");
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("out_biz_no", payRecord.getId());
        jSONObject.put("partner_id", this.alipayConfiguration.getPId());
        jSONObject.put("buyer_id", openid);
        jSONObject.put("tiny_app_id", this.alipayConfiguration.getAppid());
        jSONObject.put("order_create_time", DateUtil.format(payRecord.getCreateTime(), "yyyy-MM-dd HH:mm:ss"));
        jSONObject.put("order_modified_time", DateUtil.format(new Date(), "yyyy-MM-dd HH:mm:ss"));
        jSONObject.put(Constants.ATTRNAME_AMOUNT, payRecord.getPayAmount().setScale(2, RoundingMode.HALF_UP));
        jSONObject.put("pay_amount", payRecord.getPayAmount().setScale(2, RoundingMode.HALF_UP));
        jSONObject.put("trade_no", payRecord.getOutTradeNo());
        jSONObject.put("order_type", "HOSPITAL_ORDER");
        jSONObject.put("out_biz_type", "HOSPITAL_APPOINTMENT");
        jSONObject.put("merchant_order_status", status);
        JSONArray item_order_list = new JSONArray();
        JSONObject item_order = new JSONObject();
        item_order.put("item_name", "挂号单");
        item_order.put("quantity", "1");
        item_order.put("sku_id", "1");
        item_order.put("unit_price", "15.00");
        item_order_list.add(item_order);
        jSONObject.put("item_order_list", item_order_list);
        JSONObject ext_info = new JSONObject();
        ext_info.put("hospital", "辽阳市中医院");
        ext_info.put("hospital_register_id", "46450464521100211A2101");
        ext_info.put("department", registerRecord.getDeptName());
        ext_info.put("dept_loc", "1号楼3层门诊6区");
        Patient patient = this.patientService.getById(registerRecord.getPatientId());
        ext_info.put("patient", patient.getName());
        ext_info.put("scheduled_time", DateUtil.format(new Date(), "yyyy-MM-dd HH:mm:ss"));
        String url = StrUtil.format("alipays://platformapi/startapp?appId={}&page={}", this.alipayConfiguration.getAppid(), URLUtil.encode("pages/hospital/registerRecordList/registerRecordList"));
        ext_info.put("merchant_order_link_page", url);
        jSONObject.put("ext_info", ext_info);
        content.setBody(JSONObject.toJSONString(jSONObject));
        request.setContent(content);
        try {
            log.info("发送支付宝挂号消息，payRecordId={}, status={}, department={}", payRecord.getId(), status, registerRecord.getDeptName());
            AlipayCommerceAppAuthUploadResponse response = this.alipayClient.execute(request, sessionKey);
            log.info("支付宝挂号消息返回，payRecordId={}, success={}, body={}", payRecord.getId(), response.isSuccess(), response.getBody());
            if (!response.isSuccess()) {
                log.warn("支付宝挂号消息返回失败，payRecordId={}, subMsg={}", payRecord.getId(), response.getSubMsg());
            }
        } catch (Exception e) {
            log.error("发送支付宝挂号消息异常，payRecordId={}", payRecord.getId(), e);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void departmentUpload() throws AlipayApiException {
        // 查询一级科室并批量同步到支付宝。
        log.info("支付宝科室同步开始");
        LambdaQueryWrapper<Department> query = new LambdaQueryWrapper<Department>()
                .eq(Department::getStatus, 0)
                .eq(Department::getParentId, 0)
                .eq(Department::getDeptType, 1)
                .orderByDesc(Department::getId);
        List<Department> departments = this.departmentService.list(query);
        List<UploadDepartmentDTO> departmentDTOS = new ArrayList<>();
        if (departments != null && departments.size() > 0) {
            for (Department dept : departments) {
                UploadDepartmentDTO dto = new UploadDepartmentDTO();
                dto.setDepartment_id(dept.getId().toString());
                dto.setDepartment_name(dept.getDeptName());
                dto.setDepartment_type("一级科室");
                String url = StrUtil.format("alipays://platformapi/startapp?appId={}&page={}", this.alipayConfiguration.getAppid(), URLUtil.encode("pages/hospital/doctorSelect/doctorSelect?departmentId=" + dept.getId().toString()));
                dto.setDepartment_url(url);
                dto.setHospital_name("辽阳市中医院");
                departmentDTOS.add(dto);
            }
        }
        log.info("支付宝科室同步准备完成，count={}", departmentDTOS.size());
        this.alipayCommerceMedicalService.departmentUpload(departmentDTOS);
        log.info("支付宝科室同步已提交，count={}", departmentDTOS.size());
    }

    public AlipaySystemOauthTokenResponse refreshToken(String refreshToken) throws AlipayApiException {
        // 刷新支付宝系统令牌并返回给上层处理。
        log.info("支付宝刷新令牌开始");
        AlipaySystemOauthTokenRequest request = new AlipaySystemOauthTokenRequest();
        request.setGrantType("refresh_token");
        request.setCode(refreshToken);
        AlipaySystemOauthTokenResponse response = this.alipayClient.execute(request);
        log.info("支付宝刷新令牌完成，success={}", response.isSuccess());
        return response;
    }
}
