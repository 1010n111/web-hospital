package com.hospital.server.controller.wechat;

import com.tencentcloudapi.common.Credential;
import com.tencentcloudapi.common.exception.TencentCloudSDKException;
import com.tencentcloudapi.common.profile.ClientProfile;
import com.tencentcloudapi.common.profile.HttpProfile;
import com.tencentcloudapi.sms.v20190711.SmsClient;
import com.tencentcloudapi.sms.v20190711.models.SendSmsRequest;
import com.tencentcloudapi.sms.v20190711.models.SendSmsResponse;
import com.hospital.server.config.SmsConfiguration;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

@Component
public class WechatSendSms {
    private static final Logger log = LoggerFactory.getLogger(WechatSendSms.class);
    private static SmsConfiguration staticSmsConfig;
    private final SmsConfiguration instanceSmsConfig;

    @Autowired
    public WechatSendSms(SmsConfiguration smsConfig) {
        staticSmsConfig = smsConfig;
        this.instanceSmsConfig = smsConfig;
        log.info("短信组件初始化完成，sdkAppId:{}，templateId:{}，signName:{}", smsConfig.getSdkAppId(), smsConfig.getTemplateId(), smsConfig.getSignName());
    }

    /**
     * 使用静态方法发送短信，兼容非Spring托管调用场景。
     */
    public static String sendSms(String[] phoneNumbers, String[] templateParams) {
        try {
            SmsConfiguration config = getConfig();
            log.info("准备发送短信，phoneCount:{}，templateParamCount:{}，sdkAppId:{}，templateId:{}", phoneNumbers == null ? 0 : phoneNumbers.length, templateParams == null ? 0 : templateParams.length, config.getSdkAppId(), config.getTemplateId());
            Credential cred = new Credential(config.getSecretId(), config.getSecretKey());
            HttpProfile httpProfile = new HttpProfile();
            httpProfile.setReqMethod("POST");
            httpProfile.setConnTimeout(60);
            httpProfile.setWriteTimeout(60);
            httpProfile.setReadTimeout(60);
            httpProfile.setEndpoint("sms.tencentcloudapi.com");
            ClientProfile clientProfile = new ClientProfile();
            clientProfile.setSignMethod(ClientProfile.SIGN_SHA256);
            clientProfile.setHttpProfile(httpProfile);
            SmsClient client = new SmsClient(cred, "ap-guangzhou", clientProfile);
            SendSmsRequest req = new SendSmsRequest();
            String sdkAppId = config.getSdkAppId();
            req.setSmsSdkAppid(sdkAppId);
            String signName = config.getSignName();
            req.setSign(signName);
            String templateId = config.getTemplateId();
            req.setTemplateID(templateId);
            req.setTemplateParamSet(templateParams);
            req.setPhoneNumberSet(phoneNumbers);
            req.setSessionContext("");
            req.setExtendCode("");
            req.setSenderId("");
            SendSmsResponse res = client.SendSms(req);
            log.info("短信发送完成，requestId:{}", res.getRequestId());
            return res.getRequestId();
        } catch (TencentCloudSDKException e) {
            log.error("发送短信异常，phoneCount:{}，templateParamCount:{}", phoneNumbers == null ? 0 : phoneNumbers.length, templateParams == null ? 0 : templateParams.length, e);
            return "false";
        }
    }

    /**
     * 获取短信配置，优先使用Spring注入配置。
     */
    private static SmsConfiguration getConfig() {
        if (staticSmsConfig != null) {
            return staticSmsConfig;
        }
        log.warn("短信配置未通过Spring注入，使用默认配置");
        SmsConfiguration defaultConfig = new SmsConfiguration();
        defaultConfig.setSecretId("AKIDJtjy870kJjz62mLjz74pPtHVYgzENPXf");
        defaultConfig.setSecretKey("3BFE7wcAauALSTPDujQ4cBdx784sX7a8");
        defaultConfig.setSdkAppId("1401027099");
        defaultConfig.setSignName("银川丽人妇产医院");
        defaultConfig.setTemplateId("2503442");
        return defaultConfig;
    }

    /**
     * 发送验证码短信。
     */
    public static String sendSms(String phoneNumber, String verificationCode) {
        String formattedPhone = formatPhoneNumber(phoneNumber);
        log.info("准备发送验证码短信，phone:{}", maskPhoneNumber(formattedPhone));
        String[] phoneNumbers = {formattedPhone};
        String[] templateParams = {verificationCode, "2"};
        return sendSms(phoneNumbers, templateParams);
    }

    /**
     * 将手机号格式化为腾讯云短信要求的国际区号格式。
     */
    private static String formatPhoneNumber(String phoneNumber) {
        if (phoneNumber.startsWith("+")) {
            return phoneNumber;
        }
        if (phoneNumber.startsWith("86")) {
            return "+" + phoneNumber;
        }
        return "+86" + phoneNumber;
    }

    /**
     * 本地手动测试入口。
     */
    public static void main(String[] args) {
        String result = sendSms("15040556532", "666666");
        System.out.println("短信发送请求ID: " + result);
    }

    /**
     * 使用Spring注入配置发送短信。
     */
    public String sendSmsInstance(String[] phoneNumbers, String[] templateParams) {
        try {
            log.info("准备发送短信，phoneCount:{}，templateParamCount:{}，sdkAppId:{}，templateId:{}", phoneNumbers == null ? 0 : phoneNumbers.length, templateParams == null ? 0 : templateParams.length, this.instanceSmsConfig.getSdkAppId(), this.instanceSmsConfig.getTemplateId());
            Credential cred = new Credential(this.instanceSmsConfig.getSecretId(), this.instanceSmsConfig.getSecretKey());
            HttpProfile httpProfile = new HttpProfile();
            httpProfile.setReqMethod("POST");
            httpProfile.setConnTimeout(60);
            httpProfile.setWriteTimeout(60);
            httpProfile.setReadTimeout(60);
            httpProfile.setEndpoint("sms.tencentcloudapi.com");
            ClientProfile clientProfile = new ClientProfile();
            clientProfile.setSignMethod(ClientProfile.SIGN_SHA256);
            clientProfile.setHttpProfile(httpProfile);
            SmsClient client = new SmsClient(cred, "ap-guangzhou", clientProfile);
            SendSmsRequest req = new SendSmsRequest();
            String sdkAppId = this.instanceSmsConfig.getSdkAppId();
            req.setSmsSdkAppid(sdkAppId);
            String signName = this.instanceSmsConfig.getSignName();
            req.setSign(signName);
            String templateId = this.instanceSmsConfig.getTemplateId();
            req.setTemplateID(templateId);
            req.setTemplateParamSet(templateParams);
            req.setPhoneNumberSet(phoneNumbers);
            req.setSessionContext("");
            req.setExtendCode("");
            req.setSenderId("");
            SendSmsResponse res = client.SendSms(req);
            log.info("短信发送完成，requestId:{}", res.getRequestId());
            return res.getRequestId();
        } catch (TencentCloudSDKException e) {
            log.error("发送短信异常，phoneCount:{}，templateParamCount:{}", phoneNumbers == null ? 0 : phoneNumbers.length, templateParams == null ? 0 : templateParams.length, e);
            return "false";
        }
    }

    /**
     * 使用Spring注入配置发送验证码短信。
     */
    public String sendSmsInstance(String phoneNumber, String verificationCode) {
        String formattedPhone = formatPhoneNumber(phoneNumber);
        log.info("准备发送验证码短信，phone:{}", maskPhoneNumber(formattedPhone));
        String[] phoneNumbers = {formattedPhone};
        String[] templateParams = {verificationCode, "2"};
        return sendSmsInstance(phoneNumbers, templateParams);
    }

    private static String maskPhoneNumber(String phoneNumber) {
        if (phoneNumber == null || phoneNumber.length() <= 8) {
            return phoneNumber;
        }
        return phoneNumber.substring(0, 5) + "****" + phoneNumber.substring(phoneNumber.length() - 4);
    }
}
