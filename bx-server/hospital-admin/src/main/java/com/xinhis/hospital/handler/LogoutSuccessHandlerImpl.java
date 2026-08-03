package com.xinhis.hospital.handler;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.lang.Validator;
import com.alibaba.fastjson.JSON;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.model.LoginUser;
import com.xinhis.hospital.service.TokenService;
import com.xinhis.hospital.utils.ServletUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.logout.LogoutSuccessHandler;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 后台退出登录成功处理器。
 *
 * <p>用户退出时清理服务端登录缓存，并返回统一退出响应。</p>
 */
@Configuration
@RequiredArgsConstructor
public class LogoutSuccessHandlerImpl implements LogoutSuccessHandler {
    private static final Logger log = LoggerFactory.getLogger(LogoutSuccessHandlerImpl.class);

    private final TokenService tokenService;

    /**
     * 清理当前登录用户 Token 并输出退出成功响应。
     */
    @Override // org.springframework.security.web.authentication.logout.LogoutSuccessHandler
    public void onLogoutSuccess(HttpServletRequest request, HttpServletResponse response, Authentication authentication) throws ServletException, IOException {
        LoginUser loginUser = this.tokenService.getLoginUser(request);
        if (Validator.isNotNull(loginUser)) {
            log.info("后台用户退出登录，用户：{}", loginUser.getUsername());
            this.tokenService.delLoginUser(loginUser.getToken());
        } else {
            log.debug("退出登录时未获取到登录用户，请求地址：{}", request.getRequestURI());
        }
        ServletUtils.renderString(response, JSON.toJSONString(AjaxResult.error(200, "退出成功")));
    }
}
