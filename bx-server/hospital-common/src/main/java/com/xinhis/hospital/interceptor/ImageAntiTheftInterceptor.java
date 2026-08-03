package com.xinhis.hospital.interceptor;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * 图片防盗链拦截器。
 *
 * <p>用于限制 <code>/image/pics</code> 资源的直接外链访问：缺少 Referer
 * 时拒绝，且非微信或非同域访问时拒绝。日志只记录 uri 和 serverName 等
 * 运行时元数据，不记录完整 Referer、请求头、Cookie、Token、openid 或任何
 * 业务标识。</p>
 */
@Component
public class ImageAntiTheftInterceptor implements HandlerInterceptor {
    private static final Logger log = LoggerFactory.getLogger(ImageAntiTheftInterceptor.class);

    @Override // org.springframework.web.servlet.HandlerInterceptor
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        String requestURI = request.getRequestURI();
        if (requestURI.contains("/image/pics")) {
            String referer = request.getHeader("Referer");
            if (referer == null || referer.isEmpty()) {
                log.warn("图片访问被拒绝，原因=缺少Referer，uri={}", requestURI);
                response.sendError(403, "禁止直接访问图片");
                return false;
            }
            String userAgent = request.getHeader("User-Agent");
            boolean isWechat = userAgent != null && (userAgent.toLowerCase().contains("micromessenger") || userAgent.toLowerCase().contains("weixin"));
            String serverName = request.getServerName();
            boolean isSameDomain = referer.contains(serverName);
            if (!isWechat && !isSameDomain) {
                log.warn("图片访问被拒绝，原因=非微信且非同域，uri={}，serverName={}", requestURI, serverName);
                response.sendError(403, "只能在微信环境中查看图片");
                return false;
            }
            return true;
        }
        return true;
    }
}
