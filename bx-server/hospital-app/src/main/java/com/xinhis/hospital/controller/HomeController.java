package com.xinhis.hospital.controller;

import cn.binarywang.wx.miniapp.constant.WxMaConstants;
import com.alipay.api.AlipayConstants;
import com.xinhis.hospital.config.security.User;
import com.xinhis.hospital.config.servlet.RequestHelper;
import com.xinhis.hospital.config.servlet.ResponseHelper;
import com.xinhis.hospital.core.SecurityUtils;
import com.xinhis.hospital.model.Hospital;
import com.xinhis.hospital.service.weapp.HomeService;
import com.xinhis.hospital.service.weapp.UserService;
import com.xinhis.hospital.vo.app.HomeControllerVO;
import me.chanjar.weixin.common.api.WxConsts;
import me.chanjar.weixin.common.bean.WxJsapiSignature;
import me.chanjar.weixin.common.bean.WxOAuth2UserInfo;
import me.chanjar.weixin.common.bean.oauth2.WxOAuth2AccessToken;
import me.chanjar.weixin.common.error.WxErrorException;
import me.chanjar.weixin.mp.api.WxMpService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.HashMap;

@RestController
public class HomeController {
    private static final Logger log = LoggerFactory.getLogger(HomeController.class);
    private final HomeService homeService;
    private final WxMpService wxMpService;
    private final UserService userService;
    @Value("${weixin.mp.signin.callback.domain}")
    private String signInCallbackDomain;
    @Value("${weixin.mp.signin.callback.success}")
    private String signInCallbackSuccess;

    public HomeController(HomeService homeService, WxMpService wxMpService, UserService userService) {
        this.homeService = homeService;
        this.wxMpService = wxMpService;
        this.userService = userService;
    }

    /**
     * 查询当前用户所属医院详情。
     */
    @GetMapping({"/api/home/hospital_detail"})
    public Object hospitalDetail() {
        User user = SecurityUtils.getAuthenticationUser();
        Integer hospitalId = user.getHospitalId();
        log.info("请求/api/home/hospital_detail，hospitalId:{}", hospitalId);
        Hospital data = this.homeService.hospitalDetail(hospitalId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询首页聚合数据。
     */
    @GetMapping({"/api/home/data"})
    public Object data(RequestHelper request) {
        log.info("请求/api/home/data");
        HomeControllerVO.DataRes data = this.homeService.data(2);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 生成微信公众号H5登录授权地址。
     */
    @PostMapping({"/api/home/h5_mp_sign_url"})
    public Object h5MpSignUrl(RequestHelper request) {
        log.info("请求/api/home/h5_mp_sign_url");
        String authorizationUrl = this.wxMpService.getOAuth2Service().buildAuthorizationUrl(String.format("%s/api/home/h5_mp_sign_callback", this.signInCallbackDomain), WxConsts.OAuth2Scope.SNSAPI_USERINFO, null);
        log.info("微信公众号H5登录授权地址生成完成");
        return ResponseHelper.succeed().data(authorizationUrl);
    }

    /**
     * 生成微信公众号JSAPI签名。
     */
    @GetMapping({"/api/home/h5_mp_signature"})
    public Object h5MpSignature(RequestHelper request) {
        String url = request.getString("url", null);
        log.info("请求/api/home/h5_mp_signature");
        try {
            WxJsapiSignature jsapiSignature = this.wxMpService.createJsapiSignature(url);
            HashMap map = new HashMap();
            map.put("appId", jsapiSignature.getAppId());
            map.put("signature", jsapiSignature.getSignature());
            map.put("nonceStr", jsapiSignature.getNonceStr());
            map.put(AlipayConstants.TIMESTAMP, Long.valueOf(jsapiSignature.getTimestamp()));
            map.put("url", jsapiSignature.getUrl());
            log.info("微信公众号JSAPI签名生成完成");
            return ResponseHelper.succeed().data(map);
        } catch (WxErrorException e) {
            log.error("微信公众号JSAPI签名生成失败", e);
            return ResponseHelper.failed().codeAndMsg(500, "生成签名失败：" + e.getMessage());
        }
    }

    /**
     * 处理微信公众号H5登录回调。
     */
    @RequestMapping({"/api/home/h5_mp_sign_callback"})
    public void h5MpSignCallback(RequestHelper request, HttpServletResponse response) {
        String code = request.getString("code", null);
        log.info("请求/api/home/h5_mp_sign_callback，hasCode:{}", Boolean.valueOf(code != null));
        try {
            WxOAuth2AccessToken accessToken = this.wxMpService.getOAuth2Service().getAccessToken(code);
            String openId = accessToken.getOpenId();
            WxOAuth2UserInfo userInfo = this.wxMpService.getOAuth2Service().getUserInfo(accessToken, WxMaConstants.MiniProgramLang.ZH_CN);
            this.userService.createByH5(openId, userInfo);
            log.info("微信公众号H5登录回调处理完成");
            response.sendRedirect(this.signInCallbackSuccess + "?openId=" + openId);
        } catch (WxErrorException e) {
            log.error("微信公众号登录回调异常", e);
        } catch (Exception e2) {
            log.error("微信公众号登录回调异常", e2);
        }
    }

    /**
     * 获取微信公众号网页配置签名。
     */
    @RequestMapping({"/api/home/weapp_config"})
    public Object getWeappConfig(@RequestParam("url") String url) {
        log.info("请求/api/home/weapp_config");
        try {
            WxJsapiSignature wxJsapiSignature = this.wxMpService.createJsapiSignature(url);
            log.info("微信公众号网页配置签名生成完成");
            return ResponseHelper.succeed().data(wxJsapiSignature);
        } catch (WxErrorException e) {
            log.error("获取微信js url签名失败", e);
            return ResponseHelper.failed();
        }
    }

    /**
     * 微信公众号域名校验文件。
     */
    @RequestMapping({"/api/home/MP_verify_fmBMUg5J85C33sFZ.txt"})
    public String test() {
        log.info("请求/api/home/MP_verify_fmBMUg5J85C33sFZ.txt");
        return "fmBMUg5J85C33sFZ";
    }
}
