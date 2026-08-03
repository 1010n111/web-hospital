package com.xinhis.hospital.controller.ali;

import cn.hutool.json.JSONUtil;
import com.alipay.api.AlipayApiException;
import com.alipay.api.response.AlipayCommerceMedicalIndustrydataHospitalUploadResponse;
import com.alipay.api.response.AlipayEcoCityserviceCityserviceEnergySendResponse;
import com.alipay.api.response.AlipaySystemOauthTokenResponse;
import com.alipay.api.response.AlipayUserInfoShareResponse;
import com.xinhis.hospital.config.security.User;
import com.xinhis.hospital.config.servlet.ResponseHelper;
import com.xinhis.hospital.core.Assert;
import com.xinhis.hospital.core.SecurityUtils;
import com.xinhis.hospital.model.vo.AliMedicalAuthVO;
import com.xinhis.hospital.service.aliapp.AliService;
import com.xinhis.hospital.service.aliapp.AlipayCommerceMedicalService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;
import java.io.UnsupportedEncodingException;

@RequestMapping({"/api/alipay"})
@RestController
public class AlipayController {
    private static final Logger log = LoggerFactory.getLogger(AlipayController.class);

    @Resource
    private AliService aliService;

    @Resource
    private AlipayCommerceMedicalService alipayCommerceMedicalService;

    /**
     * 获取支付宝医保授权信息。
     */
    @GetMapping({"/medicalAuth"})
    public Object medicalAuth(@RequestParam("callUrl") String callUrl) throws UnsupportedEncodingException {
        log.info("请求/api/alipay/medicalAuth，callUrl={}", callUrl);
        User user = SecurityUtils.getAuthenticationUser();
        AliMedicalAuthVO data = this.aliService.medicalAuth(callUrl, user);
        log.info("medicalAuth接口结果返回={}", JSONUtil.toJsonStr(data));
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 获取支付宝用户授权共享信息。
     */
    @GetMapping({"/userInfoShare"})
    public Object userInfoShare() {
        log.info("请求/api/alipay/userInfoShare");
        User user = SecurityUtils.getAuthenticationUser();
        AlipayUserInfoShareResponse data = this.alipayCommerceMedicalService.userInfoShare(user);
        log.info("userInfoShare接口结果返回={}", JSONUtil.toJsonStr(data));
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 支付宝蚂蚁森林能量收集。
     */
    @GetMapping({"/energyCollect"})
    public Object energyCollect(@RequestParam("scene") String scene, @RequestParam("outerNo") String outerNo) {
        log.info("请求/api/alipay/energyCollect，scene={}，outerNo={}", scene, outerNo);
        Assert.notNull(scene, "支付宝蚂蚁森林能量收集场景值不能为空");
        Assert.notNull(outerNo, "支付宝蚂蚁森林能量收集业务编码不能为空");
        log.info("支付宝蚂蚁森林能量收集场景值scene={}", scene);
        log.info("支付宝蚂蚁森林能量收集业务编码outerNo={}", outerNo);
        User user = SecurityUtils.getAuthenticationUser();
        String sceneAli = "hoinquire";
        if ("1".equals(scene)) {
            sceneAli = "horegister";
        }
        log.info("支付宝蚂蚁森林能量收集转换后场景值sceneAli={}", sceneAli);
        AlipayEcoCityserviceCityserviceEnergySendResponse data = this.alipayCommerceMedicalService.energyCollect(user.getSessionKey(), sceneAli, outerNo);
        log.info("energyCollect接口结果返回={}", JSONUtil.toJsonStr(data));
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 同步医院基础信息到支付宝。
     */
    @GetMapping({"/hospitalUpload"})
    public Object hospitalUpload() throws AlipayApiException {
        log.info("请求/api/alipay/hospitalUpload");
        AlipayCommerceMedicalIndustrydataHospitalUploadResponse response = this.alipayCommerceMedicalService.hospitalUpload();
        log.info("hospitalUpload接口结果返回={}", JSONUtil.toJsonStr(response));
        return ResponseHelper.succeed().data(response);
    }

    /**
     * 同步科室基础信息到支付宝。
     */
    @GetMapping({"/departmentUpload"})
    public Object departmentUpload() throws AlipayApiException {
        log.info("请求/api/alipay/departmentUpload");
        this.aliService.departmentUpload();
        log.info("departmentUpload接口处理完成");
        return ResponseHelper.succeed();
    }

    /**
     * 根据支付宝刷新令牌换取新的授权访问令牌。
     */
    @GetMapping({"/refreshAliToken"})
    public Object refreshAliToken(@RequestParam("refreshToken") String refreshToken) throws AlipayApiException {
        log.info("请求/api/alipay/refreshAliToken");
        AlipaySystemOauthTokenResponse response = this.aliService.refreshToken(refreshToken);
        log.info("refreshAliToken接口处理完成，success={}", Boolean.valueOf(response != null && response.isSuccess()));
        return ResponseHelper.succeed().data(response);
    }
}
