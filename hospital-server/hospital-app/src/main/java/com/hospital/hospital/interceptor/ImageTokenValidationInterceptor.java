package com.hospital.server.interceptor;

import com.hospital.server.config.security.UserDetailsServiceImpl;
import com.hospital.server.constant.Constants;
import com.hospital.server.core.ServiceException;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * 图片访问鉴权拦截器，限制图片资源只能在受控场景下访问。
 */
@Component
public class ImageTokenValidationInterceptor implements HandlerInterceptor {

    private static final org.slf4j.Logger log = org.slf4j.LoggerFactory.getLogger(ImageTokenValidationInterceptor.class);

    @Autowired
    private UserDetailsServiceImpl userDetailsService;

    /**
     * 校验图片请求来源与身份信息。
     *
     * @param request 请求对象
     * @param response 响应对象
     * @param handler 当前处理器
     * @return 是否放行
     */
    @Override // org.springframework.web.servlet.HandlerInterceptor
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        String requestURI = request.getRequestURI();
        if (requestURI.contains("/image/pics")) {
            String referer = request.getHeader("Referer");
            if (referer == null || referer.isEmpty()) {
                log.warn("图片访问被拒绝，原因=缺少来源页，uri={}, server={}", requestURI, request.getServerName());
                response.sendError(403, "禁止直接访问图片");
                return false;
            }
            String userAgent = request.getHeader("User-Agent");
            boolean isWechat = userAgent != null && (userAgent.toLowerCase().contains("micromessenger") || userAgent.toLowerCase().contains("weixin"));
            String serverName = request.getServerName();
            boolean isSameDomain = referer.contains(serverName);
            if (!isWechat && !isSameDomain) {
                log.warn("图片访问被拒绝，原因=来源不合法，uri={}, server={}", requestURI, serverName);
                response.sendError(403, "只能在微信环境中查看图片");
                return false;
            }
            String authHeader = StringUtils.trimToNull(request.getHeader("Authorization"));
            if (authHeader != null && authHeader.startsWith(Constants.TOKEN_PREFIX)) {
                try {
                    String authToken = authHeader.substring(Constants.TOKEN_PREFIX.length());
                    UserDetails userDetails = this.userDetailsService.loadUserByToken(authToken);
                    if (userDetails != null) {
                        UsernamePasswordAuthenticationToken authentication = new UsernamePasswordAuthenticationToken(userDetails, null, userDetails.getAuthorities());
                        authentication.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                        SecurityContextHolder.getContext().setAuthentication(authentication);
                    }
                    return true;
                } catch (ServiceException e) {
                    log.warn("图片访问认证失败，原因=token无效或过期，uri={}, server={}", requestURI, serverName);
                    response.sendError(401, "token已过期或无效");
                    return false;
                } catch (Exception e2) {
                    log.error("图片访问认证异常，原因=系统校验失败，uri={}, server={}, 异常类型={}, 消息={}", requestURI, serverName, e2.getClass().getSimpleName(), e2.getMessage(), e2);
                    response.sendError(401, "身份验证失败");
                    return false;
                }
            }
            log.warn("图片访问被拒绝，原因=缺少有效认证，uri={}, server={}", requestURI, serverName);
            response.sendError(401, "缺少有效的身份验证token");
            return false;
        }
        return true;
    }
}
