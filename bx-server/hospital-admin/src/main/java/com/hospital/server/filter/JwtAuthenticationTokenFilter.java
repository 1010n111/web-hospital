package com.hospital.server.filter;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.lang.Validator;
import com.hospital.server.model.LoginUser;
import com.hospital.server.service.TokenService;
import com.hospital.server.utils.SecurityUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * JWT 认证过滤器。
 *
 * <p>每次请求进入业务接口前，解析登录用户并在通过 Token 校验后写入 Spring Security 上下文。</p>
 */
@Component
@RequiredArgsConstructor
public class JwtAuthenticationTokenFilter extends OncePerRequestFilter {

    private static final Logger log = LoggerFactory.getLogger(JwtAuthenticationTokenFilter.class);

    private final TokenService tokenService;

    /**
     * 解析请求中的 Token 信息，刷新登录状态并构建当前请求的认证上下文。
     */
    @Override // org.springframework.web.filter.OncePerRequestFilter
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain chain) throws ServletException, IOException {
        LoginUser loginUser = this.tokenService.getLoginUser(request);
        if (Validator.isNotNull(loginUser) && Validator.isNull(SecurityUtils.getAuthentication())) {
            this.tokenService.verifyToken(loginUser);
            UsernamePasswordAuthenticationToken authenticationToken = new UsernamePasswordAuthenticationToken(loginUser, null, loginUser.getAuthorities());
            authenticationToken.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
            SecurityContextHolder.getContext().setAuthentication(authenticationToken);
            log.debug("JWT认证通过，用户：{}，请求地址：{}", loginUser.getUsername(), request.getRequestURI());
        } else if (Validator.isNull(loginUser)) {
            log.debug("未获取到登录用户信息，请求地址：{}", request.getRequestURI());
        } else {
            log.debug("当前请求已存在认证上下文，请求地址：{}", request.getRequestURI());
        }
        chain.doFilter(request, response);
    }
}
