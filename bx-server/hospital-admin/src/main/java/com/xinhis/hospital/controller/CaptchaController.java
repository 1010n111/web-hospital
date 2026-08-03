package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import cn.hutool.captcha.CaptchaUtil;
import cn.hutool.captcha.LineCaptcha;
import cn.hutool.captcha.generator.RandomGenerator;
import cn.hutool.core.util.IdUtil;
import cn.hutool.core.util.RandomUtil;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.constant.Constants;
import com.xinhis.hospital.utils.RedisCache;
import org.apache.poi.hssf.usermodel.HSSFFont;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.awt.*;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/**
 * 验证码控制器。
 */
@RestController
@RequiredArgsConstructor
public class CaptchaController {

    private final RedisCache redisCache;

    /**
     * 生成随机验证码图片。
     */
    @RequestMapping({"/randomCaptchaCode"})
    public AjaxResult randomCaptchaCode() {
        Map<String, Object> ajax = new HashMap<>();
        String uuid = IdUtil.simpleUUID();
        String verifyKey = Constants.CAPTCHA_CODE_KEY + uuid;
        RandomGenerator randomGenerator = new RandomGenerator(RandomUtil.BASE_NUMBER, 4);
        LineCaptcha lineCaptcha = CaptchaUtil.createLineCaptcha(160, 60);
        lineCaptcha.setBackground(Color.gray);
        lineCaptcha.setFont(new Font(HSSFFont.FONT_ARIAL, 1, 48));
        lineCaptcha.setGenerator(randomGenerator);
        lineCaptcha.createCode();
        String code = lineCaptcha.getCode();
        this.redisCache.setCacheObject(verifyKey, code, Constants.CAPTCHA_EXPIRATION, TimeUnit.MINUTES);
        ajax.put("enabled", true);
        ajax.put("uuid", uuid);
        ajax.put("img", lineCaptcha.getImageBase64());
        return AjaxResult.success(ajax);
    }
}
