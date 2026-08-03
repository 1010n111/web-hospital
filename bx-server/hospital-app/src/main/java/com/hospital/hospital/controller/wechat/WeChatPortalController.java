package com.hospital.server.controller.wechat;

import com.alipay.api.AlipayConstants;
import me.chanjar.weixin.mp.api.WxMpService;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;

@RequestMapping({"/wxservice/portal"})
@RestController
public class WeChatPortalController {
    private static final Logger log = LoggerFactory.getLogger(WeChatPortalController.class);

    @Resource
    private WxMpService wxService;

    @Value("${weixin.mp.appid}")
    private String mpappId;

    /**
     * 微信公众号服务器接入认证。
     */
    @GetMapping(produces = {"text/plain;charset=utf-8"})
    public String authGet(@RequestParam(name = "signature", required = false) String signature, @RequestParam(name = AlipayConstants.TIMESTAMP, required = false) String timestamp, @RequestParam(name = "nonce", required = false) String nonce, @RequestParam(name = "echostr", required = false) String echostr) {
        log.info("\n接收到来自微信服务器的认证消息：[{}, {}, {}, {}]", signature, timestamp, nonce, echostr);
        if (StringUtils.isAnyBlank(signature, timestamp, nonce, echostr)) {
            log.warn("微信公众号服务器认证失败，请求参数为空，signature:{}，timestamp:{}，nonce:{}，echostr:{}", signature, timestamp, nonce, echostr);
            throw new IllegalArgumentException("请求参数非法，请核实!");
        }
        String appid = this.mpappId;
        log.info("微信公众号服务器认证切换appid配置，appid={}", appid);
        if (!this.wxService.switchover(appid)) {
            log.warn("微信公众号服务器认证失败，未找到appid配置，appid={}", appid);
            throw new IllegalArgumentException(String.format("未找到对应appid=[%s]的配置，请核实！", appid));
        }
        if (this.wxService.checkSignature(timestamp, nonce, signature)) {
            log.info("微信公众号服务器认证成功，appid={}", appid);
            return echostr;
        }
        log.warn("微信公众号服务器认证失败，签名校验未通过，appid={}，timestamp:{}，nonce:{}", appid, timestamp, nonce);
        return "非法请求";
    }
}
