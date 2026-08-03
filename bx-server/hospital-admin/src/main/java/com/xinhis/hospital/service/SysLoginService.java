package com.xinhis.hospital.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.date.DateUtil;
import com.xinhis.hospital.constant.Constants;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.model.LoginUser;
import com.xinhis.hospital.model.SysUser;
import com.xinhis.hospital.utils.IpUtils;
import com.xinhis.hospital.utils.RedisCache;
import com.xinhis.hospital.utils.ServletUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Component;


/**
 * 后台登录服务，负责验证码校验、Spring Security 认证和登录信息落库。
 */
@Component
@RequiredArgsConstructor
public class SysLoginService {
    private static final Logger log = LoggerFactory.getLogger(SysLoginService.class);

    private final TokenService tokenService;

    private final AuthenticationManager authenticationManager;

    private final RedisCache redisCache;

    private final SysUserService sysUserService;

    /**
     * 执行后台登录流程；日志不输出密码、验证码、uuid 或生成后的 token。
     */
    public String login(String username, String password, String code, String uuid) {
        String verifyKey = Constants.CAPTCHA_CODE_KEY + uuid;
        String captcha = this.redisCache.getCacheObject(verifyKey);
        this.redisCache.deleteObject(verifyKey);
        if (!code.equalsIgnoreCase(captcha)) {
            log.warn("后台登录验证码校验失败");
            throw new CustomException("验证码错误");
        }
        try {
            Authentication authentication = this.authenticationManager.authenticate(new UsernamePasswordAuthenticationToken(username, password));
            LoginUser loginUser = (LoginUser) authentication.getPrincipal();
            recordLoginInfo(loginUser.getUser());
            log.info("后台用户登录成功，userId={}", loginUser.getUser().getUserId());
            return this.tokenService.createToken(loginUser);
        } catch (Exception e) {
            log.warn("后台用户登录认证失败");
            throw new CustomException("用户名或密码错误");
        }
    }

    /**
     * 记录最近登录 IP 和时间，只更新用户审计字段，不记录认证凭据。
     */
    public void recordLoginInfo(SysUser user) {
        user.setLoginIp(IpUtils.getIpAddr(ServletUtils.getRequest()));
        user.setLoginDate(DateUtil.date());
        user.setUpdateBy(user.getUserName());
        this.sysUserService.updateUserProfile(user);
    }
}
