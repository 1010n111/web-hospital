package com.xinhis.hospital.config.security;

import com.xinhis.hospital.config.servlet.ResponseHelper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.web.AuthenticationEntryPoint;
import org.springframework.stereotype.Component;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@Component
public class AjaxAuthenticationEntryPoint implements AuthenticationEntryPoint {
    private static final Logger log = LoggerFactory.getLogger(AjaxAuthenticationEntryPoint.class);

    /**
     * 未登录用户访问受保护资源时，统一返回 JSON 格式的 401 响应。
     */
    @Override // org.springframework.security.web.AuthenticationEntryPoint
    public void commence(HttpServletRequest httpServletRequest, HttpServletResponse httpServletResponse, AuthenticationException e) throws ServletException, IOException {
        log.warn("未登录访问受保护资源，method:{}，uri:{}", httpServletRequest.getMethod(), httpServletRequest.getRequestURI());
        ResponseHelper.failed().codeAndMsg(401, "未登陆").write(httpServletResponse, "application/json;charset=UTF-8");
    }
}
