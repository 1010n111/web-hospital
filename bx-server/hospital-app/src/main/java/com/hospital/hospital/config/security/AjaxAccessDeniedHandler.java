package com.hospital.server.config.security;

import com.hospital.server.config.servlet.ResponseHelper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.web.access.AccessDeniedHandler;
import org.springframework.stereotype.Component;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@Component
public class AjaxAccessDeniedHandler implements AccessDeniedHandler {
    private static final Logger log = LoggerFactory.getLogger(AjaxAccessDeniedHandler.class);

    /**
     * 已认证用户访问无权限资源时，统一返回 JSON 格式的 403 响应。
     */
    @Override // org.springframework.security.web.access.AccessDeniedHandler
    public void handle(HttpServletRequest httpServletRequest, HttpServletResponse httpServletResponse, AccessDeniedException e) throws ServletException, IOException {
        log.warn("访问被拒绝，method:{}，uri:{}", httpServletRequest.getMethod(), httpServletRequest.getRequestURI());
        ResponseHelper.failed().codeAndMsg(403, "无权限").write(httpServletResponse, "application/json;charset=UTF-8");
    }
}
