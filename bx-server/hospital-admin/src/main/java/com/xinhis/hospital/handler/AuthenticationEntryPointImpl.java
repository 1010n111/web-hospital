package com.xinhis.hospital.handler;

import cn.hutool.core.util.StrUtil;
import com.alibaba.fastjson.JSON;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.utils.ServletUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.web.AuthenticationEntryPoint;
import org.springframework.stereotype.Component;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.Serializable;

/**
 * 认证失败处理器。
 *
 * <p>当请求未登录或 Token 无效时，统一返回 401 响应。</p>
 */
@Component
public class AuthenticationEntryPointImpl implements AuthenticationEntryPoint, Serializable {
    private static final Logger log = LoggerFactory.getLogger(AuthenticationEntryPointImpl.class);
    private static final long serialVersionUID = -8970718410437077606L;

    /**
     * 输出认证失败响应，避免未认证请求继续访问受保护资源。
     */
    @Override // org.springframework.security.web.AuthenticationEntryPoint
    public void commence(HttpServletRequest request, HttpServletResponse response, AuthenticationException e) throws IOException {
        String msg = StrUtil.format("请求访问：{}，认证失败，无法访问系统资源", request.getRequestURI());
        log.warn("后台认证失败，请求地址：{}，原因：{}", request.getRequestURI(), e.getMessage());
        ServletUtils.renderString(response, JSON.toJSONString(AjaxResult.error(401, msg)));
    }
}
