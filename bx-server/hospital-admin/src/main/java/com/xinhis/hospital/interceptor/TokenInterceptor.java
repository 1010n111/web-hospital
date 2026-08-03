package com.xinhis.hospital.interceptor;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Token 拦截器预留实现。
 *
 * <p>当前默认拦截请求，后续如启用自定义 Token 校验逻辑，可在此处扩展。</p>
 */
@Component
public class TokenInterceptor implements HandlerInterceptor {
    private static final Logger log = LoggerFactory.getLogger(TokenInterceptor.class);

    /**
     * 进入 Controller 前执行 Token 拦截逻辑。
     */
    @Override // org.springframework.web.servlet.HandlerInterceptor
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        log.debug("TokenInterceptor 拦截请求，请求地址：{}", request.getRequestURI());
        return false;
    }
}
