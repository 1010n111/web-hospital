package com.xinhis.hospital.service.aliapp;

import cn.hutool.core.date.DateField;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.StrUtil;
import cn.hutool.json.JSONUtil;
import com.alibaba.fastjson.JSONObject;
import com.alipay.api.AlipayApiException;
import com.alipay.api.AlipayClient;
import com.alipay.api.request.*;
import com.alipay.api.response.*;
import com.xinhis.hospital.config.alipay.AlipayConfiguration;
import com.xinhis.hospital.config.security.User;
import com.xinhis.hospital.model.AlipayCommerceMedicalRecord;
import com.xinhis.hospital.service.aliapp.dto.PayDTO;
import com.xinhis.hospital.service.aliapp.dto.RefundDTO;
import com.xinhis.hospital.service.aliapp.dto.TradePayDTO;
import com.xinhis.hospital.service.aliapp.dto.UploadDepartmentDTO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.*;

@Service
public class AlipayCommerceMedicalService {
    private static final Logger log = LoggerFactory.getLogger(AlipayCommerceMedicalService.class);

    @Resource
    @Lazy
    private AlipayClient alipayClient;

    @Resource
    @Lazy
    private AlipayConfiguration alipayConfiguration;

    public AlipayCommerceMedicalAuthinfoAuthQueryResponse queryMedicalAuth(String callUrl, User user) {
        // 先查询当前用户是否已完成医保授权。
        String accessToken = user.getSessionKey();
        String reqBizNo = UUID.randomUUID().toString().replaceAll("-", "");
        AlipayCommerceMedicalAuthinfoAuthQueryRequest request = new AlipayCommerceMedicalAuthinfoAuthQueryRequest();
        JSONObject bizContent = new JSONObject();
        bizContent.put("alipay_user_id", user.getOpenid());
        bizContent.put("req_biz_no", reqBizNo);
        bizContent.put("org_app_id", this.alipayConfiguration.getOrgAppId());
        bizContent.put("ins_code", "NATHSA");
        bizContent.put("org_code", this.alipayConfiguration.getOrgCode());
        bizContent.put("org_chnl_crtf_code", this.alipayConfiguration.getOrgChnlCrtfCode());
        bizContent.put("ol_biz_type_code", "04107");
        bizContent.put("call_url", callUrl);
        JSONObject extendParams = new JSONObject();
        bizContent.put("extend_params", extendParams);
        request.setBizContent(JSONObject.toJSONString(bizContent));
        log.info("查询支付宝医保授权，userId={}, reqBizNo={}", user.getUserId(), reqBizNo);
        try {
            AlipayCommerceMedicalAuthinfoAuthQueryResponse response = this.alipayClient.execute(request, accessToken);
            log.info("支付宝医保授权查询返回，reqBizNo={}, success={}", reqBizNo, response.isSuccess());
            if (!response.isSuccess()) {
                log.warn("支付宝医保授权查询失败，reqBizNo={}, subMsg={}", reqBizNo, response.getSubMsg());
                return null;
            }
            return response;
        } catch (Exception e) {
            log.error("查询医保是否授权相关接口异常，reqBizNo={}", reqBizNo, e);
            return null;
        }
    }

    public AlipayUserInfoShareResponse userInfoShare(User user) {
        return userInfoShare(user.getSessionKey());
    }

    public AlipayUserInfoShareResponse userInfoShare(String accessToken) {
        AlipayUserInfoShareRequest request = new AlipayUserInfoShareRequest();
        try {
            AlipayUserInfoShareResponse response = this.alipayClient.execute(request, accessToken);
            log.info("支付宝返回：{}", JSONUtil.toJsonStr(response));
            if (response.isSuccess()) {
                return response;
            }
            return null;
        } catch (AlipayApiException e) {
            throw new RuntimeException(e);
        }
    }

    public TradePayDTO tradeAppPay(PayDTO payDTO) {
        if (payDTO.getIsInsurancePay().booleanValue()) {
            return commerceTrade(payDTO);
        }
        return commonTrade(payDTO);
    }

    private TradePayDTO commonTrade(PayDTO payDTO) {
        // 自费订单走普通支付下单。
        String notifyUrl = this.alipayConfiguration.getCallbackDomain() + "/api/pay_record/paymentAlipayCallback";
        Date payTimeOut = DateUtil.offset(new Date(), DateField.DAY_OF_MONTH, 1);
        AlipayTradeCreateRequest request = new AlipayTradeCreateRequest();
        request.setNotifyUrl(notifyUrl);
        JSONObject bizContent = new JSONObject();
        bizContent.put("buyer_id", payDTO.getBuyerId());
        bizContent.put("out_trade_no", payDTO.getOutTradeNo());
        bizContent.put("total_amount", payDTO.getTotalAmount());
        bizContent.put("subject", payDTO.getSubject());
        bizContent.put("body", JSONUtil.toJsonStr(payDTO.getBody()));
        bizContent.put("time_expire", DateUtil.format(payTimeOut, "yyyy-MM-dd HH:mm:ss"));
        request.setBizContent(JSONObject.toJSONString(bizContent));
        log.info("支付宝自费支付下单，outTradeNo={}, amount={}", payDTO.getOutTradeNo(), payDTO.getTotalAmount());
        try {
            AlipayTradeCreateResponse response = this.alipayClient.execute(request);
            log.info("支付宝自费支付返回，outTradeNo={}, success={}, tradeNo={}", payDTO.getOutTradeNo(), response.isSuccess(), response.getTradeNo());
            if (!response.isSuccess()) {
                log.warn("支付宝自费支付失败，outTradeNo={}, subMsg={}", payDTO.getOutTradeNo(), response.getSubMsg());
                return null;
            }
            TradePayDTO dto = new TradePayDTO();
            dto.setTradeNo(response.getTradeNo());
            return dto;
        } catch (AlipayApiException e) {
            log.error("支付宝自费支付异常，outTradeNo={}", payDTO.getOutTradeNo(), e);
            return null;
        }
    }

    private TradePayDTO commerceTrade(PayDTO payDTO) {
        // 医保订单走医保支付下单。
        String notifyUrl = this.alipayConfiguration.getCallbackDomain() + "/api/pay_record/paymentAlipayCallback";
        Date payTimeOut = DateUtil.offset(new Date(), DateField.DAY_OF_MONTH, 1);
        AlipayTradeAppPayRequest request = new AlipayTradeAppPayRequest();
        request.setNotifyUrl(notifyUrl);
        JSONObject bizContent = new JSONObject();
        bizContent.put("buyer_id", payDTO.getBuyerId());
        bizContent.put("out_trade_no", payDTO.getOutTradeNo());
        bizContent.put("total_amount", payDTO.getTotalAmount());
        bizContent.put("subject", payDTO.getSubject());
        bizContent.put("body", JSONUtil.toJsonStr(payDTO.getBody()));
        bizContent.put("time_expire", DateUtil.format(payTimeOut, "yyyy-MM-dd HH:mm:ss"));
        AlipayCommerceMedicalRecord medicalRecord = payDTO.getMedicalRecord();
        JSONObject extendParams = new JSONObject();
        extendParams.put("sys_service_provider_id", this.alipayConfiguration.getPId());
        extendParams.put("IS_INSURANCE_PAY", "T");
        extendParams.put("medical_card_inst_id", medicalRecord.getMedicalCardInstId());
        extendParams.put("medical_card_id", medicalRecord.getMedicalCardId());
        JSONObject medicalRequesCotennt = new JSONObject();
        extendParams.put("medical_request_content", JSONObject.toJSONString(medicalRequesCotennt));
        JSONObject medicalRequesExt = new JSONObject();
        medicalRequesExt.put("gmt_out_create", DateUtil.format(new Date(), "yyyy-MM-dd HH:mm:ss"));
        medicalRequesExt.put("out_trade_no", payDTO.getOutTradeNo());
        medicalRequesExt.put("serial_no", payDTO.getPayOrdId());
        medicalRequesExt.put("bill_no", payDTO.getPayOrdId());
        medicalRequesExt.put("industry", "HOSPITAL");
        medicalRequesExt.put("org_no", this.alipayConfiguration.getOrgCode());
        medicalRequesExt.put("org_name", this.alipayConfiguration.getOrgName());
        medicalRequesExt.put("pay_auth_no", medicalRecord.getPayAuthNo());
        medicalRequesExt.put("chinfo", "gjydzf");
        medicalRequesExt.put("scene", "TREATMENT");
        medicalRequesExt.put("insurance_pay_scene", payDTO.getInsurancePayScene());
        medicalRequesExt.put("payment_city_code", this.alipayConfiguration.getPaymentCityCode());
        extendParams.put("medical_request_ext", JSONObject.toJSONString(medicalRequesExt));
        bizContent.put("extend_params", extendParams);
        request.setBizContent(JSONObject.toJSONString(bizContent));
        log.info("支付宝医保支付下单，outTradeNo={}, amount={}", payDTO.getOutTradeNo(), payDTO.getTotalAmount());
        try {
            AlipayTradeAppPayResponse response = this.alipayClient.sdkExecute(request);
            log.info("支付宝医保支付返回，outTradeNo={}, success={}", payDTO.getOutTradeNo(), response.isSuccess());
            if (!response.isSuccess()) {
                log.warn("支付宝医保支付失败，outTradeNo={}, subMsg={}", payDTO.getOutTradeNo(), response.getSubMsg());
                return null;
            }
            TradePayDTO dto = new TradePayDTO();
            dto.setBody(response.getBody());
            dto.setTradeNo(payDTO.getOutTradeNo());
            return dto;
        } catch (AlipayApiException e) {
            log.error("支付宝医保支付异常，outTradeNo={}", payDTO.getOutTradeNo(), e);
            return null;
        }
    }

    public AlipayTradeRefundResponse refundApply(RefundDTO refundDTO) {
        AlipayTradeRefundRequest request = new AlipayTradeRefundRequest();
        JSONObject bizContent = new JSONObject();
        bizContent.put("trade_no", refundDTO.getTradeNo());
        bizContent.put("out_trade_no", refundDTO.getOutTradeNo());
        bizContent.put("refund_amount", refundDTO.getRefundAmount());
        bizContent.put("out_request_no", refundDTO.getOutRequestNo());
        bizContent.put("refund_reason", "退费");
        JSONObject extendParams = new JSONObject();
        extendParams.put("cancel_serial_no", refundDTO.getRefundOutTradeNo());
        extendParams.put("cancel_bill_no", refundDTO.getRefundOutTradeNo());
        bizContent.put("extend_params", extendParams);
        request.setBizContent(JSONObject.toJSONString(bizContent));
        log.info("支付宝退款申请，tradeNo={}, outTradeNo={}, refundAmount={}", refundDTO.getTradeNo(), refundDTO.getOutTradeNo(), refundDTO.getRefundAmount());
        try {
            AlipayTradeRefundResponse response = this.alipayClient.execute(request);
            log.info("支付宝退款返回，outTradeNo={}, success={}, body={}", refundDTO.getOutTradeNo(), response.isSuccess(), response.getBody());
            if (!response.isSuccess()) {
                log.warn("支付宝退款失败，outTradeNo={}, subMsg={}", refundDTO.getOutTradeNo(), response.getSubMsg());
                return null;
            }
            return response;
        } catch (AlipayApiException e) {
            throw new RuntimeException(e);
        }
    }

    public AlipayTradeQueryResponse tradeQuery(String aliTradeNo) {
        AlipayTradeQueryRequest request = new AlipayTradeQueryRequest();
        JSONObject bizContent = new JSONObject();
        bizContent.put("trade_no", aliTradeNo);
        request.setBizContent(bizContent.toString());
        log.info("支付宝订单查询，tradeNo={}", aliTradeNo);
        try {
            AlipayTradeQueryResponse response = this.alipayClient.execute(request);
            log.info("支付宝订单查询返回，tradeNo={}, success={}, body={}", aliTradeNo, response.isSuccess(), response.getBody());
            if (!response.isSuccess()) {
                log.warn("支付宝订单查询失败，tradeNo={}, subMsg={}", aliTradeNo, response.getSubMsg());
                return response;
            }
            return response;
        } catch (AlipayApiException e) {
            throw new RuntimeException(e);
        }
    }

    public AlipayEcoCityserviceCityserviceEnergySendResponse energyCollect(String accessToken, String scene, String outerNo) {
        // 按场景收集蚂蚁森林能量。
        if ("hoinquire".equals(scene)) {
            outerNo = UUID.randomUUID().toString().replaceAll("-", "");
        }
        AlipayEcoCityserviceCityserviceEnergySendRequest request = new AlipayEcoCityserviceCityserviceEnergySendRequest();
        String questJsonStr = StrUtil.format("{\"scene\":\"{}\",\"outer_no\":\"{}\",      \"ext_info\":[{        \"ext_key\":\"ITEM_TYPE\",\"ext_value\":\"book\"        }]  }", scene, outerNo);
        request.setBizContent(StrUtil.format(questJsonStr, scene, outerNo));
        log.info("获取蚂蚁森林能量入参：{}", questJsonStr);
        AlipayEcoCityserviceCityserviceEnergySendResponse response = null;
        try {
            response = this.alipayClient.execute(request, accessToken);
            log.info("获取蚂蚁森林能量出参：{}", JSONUtil.toJsonStr(response));
        } catch (AlipayApiException e) {
            log.error("支付宝蚂蚁森林能量收集异常！", e);
        }
        return response;
    }

    public AlipayCommerceMedicalIndustrydataHospitalUploadResponse hospitalUpload() throws AlipayApiException {
        // 同步医院基础信息到支付宝。
        AlipayCommerceMedicalIndustrydataHospitalUploadRequest request = new AlipayCommerceMedicalIndustrydataHospitalUploadRequest();
        String requestId = UUID.randomUUID().toString().replaceAll("-", "");
        String jsonParam = StrUtil.format("{  \"hospital_list\":[    {      \"hospital_name\":\"辽阳市中医院\",      \"hospital_id\":\"2021003157687297\",      \"hospital_alias\":\"辽阳中医\",      \"hospital_standard_code\":\"H21100200001\",      \"hospital_province\":\"辽宁省\",      \"hospital_city\":\"辽阳市\",      \"hospital_district\":\"211099\",      \"hospital_addr\":\"辽阳市白塔区东六道街40号\",      \"hospital_lgt\":\"123.200054\",      \"hospital_lat\":\"41.280891\",      \"hospital_type\":\"公立\",      \"hospital_grade\":\"三级\",      \"hospital_work_time\":\"每天/每周工作日 8:00放7天后的号\",      \"hospital_tel\":\"0631-7838111\",      \"hospital_logo\":\"http://aaa.bbb.com/imag/1.png\"    }  ],  \"isv_pid\":\"{}\",  \"request_id\":\"{}\"}", this.alipayConfiguration.getPId(), requestId);
        request.setBizContent(jsonParam);
        log.info("支付宝同步医院信息入参，requestId={}", requestId);
        AlipayCommerceMedicalIndustrydataHospitalUploadResponse response = this.alipayClient.execute(request);
        log.info("支付宝同步医院信息出参，requestId={}, success={}, body={}", requestId, response.isSuccess(), response.getBody());
        if (response.isSuccess()) {
            log.info("支付宝医院信息同步成功，requestId={}", requestId);
            return response;
        }
        log.warn("支付宝医院信息同步失败，requestId={}, subMsg={}", requestId, response.getSubMsg());
        return null;
    }

    public void departmentUpload(List<UploadDepartmentDTO> departmentDTOS) throws AlipayApiException {
        // 批量同步一级科室到支付宝。
        AlipayCommerceMedicalIndustrydataDepartmentUploadRequest request = new AlipayCommerceMedicalIndustrydataDepartmentUploadRequest();
        Object requestId = UUID.randomUUID().toString().replaceAll("-", "");
        Map<String, Object> content = new HashMap<>();
        content.put("department_list", departmentDTOS);
        content.put("isv_pid", this.alipayConfiguration.getPId());
        content.put("request_id", requestId);
        request.setBizContent(JSONUtil.toJsonStr(content));
        log.info("支付宝科室同步入参，requestId={}, count={}", requestId, departmentDTOS == null ? 0 : departmentDTOS.size());
        AlipayCommerceMedicalIndustrydataDepartmentUploadResponse response = this.alipayClient.execute(request);
        log.info("支付宝科室同步出参，requestId={}, success={}, body={}", requestId, response.isSuccess(), response.getBody());
        if (response.isSuccess()) {
            log.info("支付宝科室同步成功，requestId={}", requestId);
        } else {
            log.warn("支付宝科室同步失败，requestId={}, subMsg={}", requestId, response.getSubMsg());
        }
    }
}
