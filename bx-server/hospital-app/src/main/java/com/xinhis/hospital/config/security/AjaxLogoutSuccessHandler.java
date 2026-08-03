package com.xinhis.hospital.config.security;

import com.xinhis.hospital.config.servlet.ResponseHelper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.logout.LogoutSuccessHandler;
import org.springframework.stereotype.Component;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@Component
public class AjaxLogoutSuccessHandler implements LogoutSuccessHandler {
    private static final Logger log = LoggerFactory.getLogger(AjaxLogoutSuccessHandler.class);

    /**
     * 登出成功后返回无状态 JSON 响应，不在日志中记录认证主体或 token。
     */
    @Override // org.springframework.security.web.authentication.logout.LogoutSuccessHandler
    public void onLogoutSuccess(HttpServletRequest httpServletRequest, HttpServletResponse httpServletResponse, Authentication authentication) throws ServletException, IOException {
        log.info("用户登出成功，method:{}，uri:{}", httpServletRequest.getMethod(), httpServletRequest.getRequestURI());
        ResponseHelper.succeed().write(httpServletResponse, "application/json");
    }
}
