package com.xinhis.hospital.config.weixin;

import cn.binarywang.wx.miniapp.api.WxMaService;
import cn.binarywang.wx.miniapp.api.impl.WxMaServiceImpl;
import cn.binarywang.wx.miniapp.config.impl.WxMaDefaultConfigImpl;
import com.github.binarywang.wxpay.config.WxPayConfig;
import com.github.binarywang.wxpay.service.impl.WxPayServiceImpl;
import me.chanjar.weixin.common.redis.RedisTemplateWxRedisOps;
import me.chanjar.weixin.mp.api.WxMpService;
import me.chanjar.weixin.mp.api.impl.WxMpServiceImpl;
import me.chanjar.weixin.mp.config.impl.WxMpRedisConfigImpl;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.redis.core.StringRedisTemplate;

/**
 * 微信相关服务配置，统一初始化公众号、小程序和微信支付客户端。
 */
@Configuration
public class WeixinConfiguration {
    private static final Logger log = LoggerFactory.getLogger(WeixinConfiguration.class);

    @Value("${weixin.weapp.appid}")
    private String weappId;

    @Value("${weixin.weapp.secretkey}")
    private String weappSecretKey;

    @Value("${weixin.pay.mchid}")
    private String mchid;

    @Value("${weixin.pay.mchkey}")
    private String mchkey;

    @Value("${weixin.pay.mchCertFile}")
    private String mchCertFile;

    @Value("${weixin.mp.appid}")
    private String mpappId;

    @Value("${weixin.mp.secret}")
    private String mpsecret;

    @Autowired(required = false)
    private StringRedisTemplate redisTemplate;

    /**
     * 公众号服务使用 Redis 保存 access_token，避免多实例重复刷新 token。
     */
    @Bean
    public WxMpService wxMpService() {
        WxMpService wxMpService = new WxMpServiceImpl();
        RedisTemplateWxRedisOps redisTemplateWxRedisOps = new RedisTemplateWxRedisOps(this.redisTemplate);
        WxMpRedisConfigImpl config = new WxMpRedisConfigImpl(redisTemplateWxRedisOps, "hospital");
        config.setAppId(this.mpappId);
        config.setSecret(this.mpsecret);
        config.setToken("scop-wechat");
        wxMpService.setWxMpConfigStorage(config);
        log.info("微信公众号服务初始化完成, redisEnabled: {}", this.redisTemplate != null);
        return wxMpService;
    }

    /**
     * 小程序服务配置 JSON 消息格式，用于小程序登录、用户信息和订阅消息等接口。
     */
    @Bean
    public WxMaService wxMaService() {
        WxMaDefaultConfigImpl config = new WxMaDefaultConfigImpl();
        config.setAppid(this.weappId);
        config.setSecret(this.weappSecretKey);
        config.setMsgDataFormat("JSON");
        WxMaService service = new WxMaServiceImpl();
        service.setWxMaConfig(config);
        log.info("微信小程序服务初始化完成");
        return service;
    }

    /**
     * 公众号支付服务，使用公众号 appId 与商户号完成支付参数签名。
     */
    @Bean(name = {"mpPayService"})
    public WxPayServiceImpl mpPayService() {
        WxPayConfig config = new WxPayConfig();
        config.setAppId(this.mpappId);
        config.setMchId(this.mchid);
        config.setMchKey(this.mchkey);
        if (StringUtils.isNotBlank(this.mchCertFile)) {
            config.setKeyPath(this.mchCertFile);
        }
        config.setSignType("MD5");
        config.setUseSandboxEnv(false);
        WxPayServiceImpl wxPayService = new WxPayServiceImpl();
        wxPayService.setConfig(config);
        log.info("微信公众号支付服务初始化完成, certConfigured: {}", StringUtils.isNotBlank(this.mchCertFile));
        return wxPayService;
    }

    /**
     * 小程序支付服务，使用小程序 appId 与商户号完成支付参数签名。
     */
    @Bean(name = {"wxPayService"})
    public WxPayServiceImpl wxPayService() {
        WxPayConfig config = new WxPayConfig();
        config.setAppId(this.weappId);
        config.setMchId(this.mchid);
        config.setMchKey(this.mchkey);
        config.setSignType("MD5");
        if (StringUtils.isNotBlank(this.mchCertFile)) {
            config.setKeyPath(this.mchCertFile);
        }
        config.setUseSandboxEnv(false);
        WxPayServiceImpl wxPayService = new WxPayServiceImpl();
        wxPayService.setConfig(config);
        log.info("微信小程序支付服务初始化完成, certConfigured: {}", StringUtils.isNotBlank(this.mchCertFile));
        return wxPayService;
    }
}
