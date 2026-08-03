package com.hospital.server.config.security;

import com.hospital.server.config.servlet.ResponseHelper;
import com.hospital.server.core.ServiceException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.web.authentication.AuthenticationFailureHandler;
import org.springframework.stereotype.Component;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@Component
public class AjaxAuthenticationFailureHandler implements AuthenticationFailureHandler {
    private static final Logger log = LoggerFactory.getLogger(AjaxAuthenticationFailureHandler.class);

    /**
     * 登录失败统一响应；业务异常保留业务提示，其他异常返回通用凭证错误。
     */
    @Override // org.springframework.security.web.authentication.AuthenticationFailureHandler
    public void onAuthenticationFailure(HttpServletRequest httpServletRequest, HttpServletResponse httpServletResponse, AuthenticationException e) throws ServletException, IOException {
        if (e.getCause() != null && (e.getCause() instanceof ServiceException)) {
            ServiceException exception = (ServiceException) e.getCause();
            log.warn("登录失败，category:service_exception，code:{}", exception.getCode());
            ResponseHelper.failed().codeAndMsg(401, "登陆失败，" + exception.getMessage()).write(httpServletResponse, "application/json;charset=UTF-8");
        } else {
            log.warn("登录失败，category:bad_credentials");
            ResponseHelper.failed().codeAndMsg(401, "账号或者密码有误").write(httpServletResponse, "application/json;charset=UTF-8");
        }
    }
}
