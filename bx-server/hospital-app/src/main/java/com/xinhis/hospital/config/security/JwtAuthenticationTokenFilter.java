package com.xinhis.hospital.config.security;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.xinhis.hospital.config.servlet.ResponseHelper;
import com.xinhis.hospital.constant.Constants;
import com.xinhis.hospital.core.ServiceException;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@Component
public class JwtAuthenticationTokenFilter extends OncePerRequestFilter {
    private static final Logger log = LoggerFactory.getLogger(JwtAuthenticationTokenFilter.class);
    private final UserDetailsServiceImpl userDetailsService;

    public JwtAuthenticationTokenFilter(UserDetailsServiceImpl userDetailsService) {
        this.userDetailsService = userDetailsService;
    }

    @Override // org.springframework.web.filter.OncePerRequestFilter
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain) throws ServletException, IOException {
        String authHeader = StringUtils.trimToNull(request.getHeader("Authorization"));
        log.debug("请求Authorization头状态，present:{}，uri:{}", Boolean.valueOf(authHeader != null), request.getRequestURI());
        if (authHeader != null) {
            try {
                // 登录接口不解析 JWT，避免登录凭证和历史 token 互相影响。
                if (authHeader.startsWith(Constants.TOKEN_PREFIX) && request.getRequestURI().indexOf(WebSecurityConfig.SIGNIN_URL) < 0) {
                    String authToken = authHeader.substring(Constants.TOKEN_PREFIX.length());
                    // token 仅用于恢复 Spring Security 上下文，不在日志中输出 token 或 claims。
                    UserDetails userDetails = this.userDetailsService.loadUserByToken(authToken);
                    if (userDetails != null) {
                        UsernamePasswordAuthenticationToken authentication = new UsernamePasswordAuthenticationToken(userDetails, null, userDetails.getAuthorities());
                        authentication.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                        SecurityContextHolder.getContext().setAuthentication(authentication);
                        log.debug("JWT认证成功，uri:{}", request.getRequestURI());
                    }
                }
            } catch (ServiceException se) {
                log.warn("JWT认证失败，code:{}，uri:{}", se.getCode(), request.getRequestURI());
                response.setStatus(200);
                response.setCharacterEncoding("UTF-8");
                response.getWriter().write(new ObjectMapper().writeValueAsString(ResponseHelper.failed().codeAndMsg(se.getCode(), se.getMessage())));
                return;
            } catch (Throwable ex) {
                log.error("JWT认证过滤器异常，uri:{}", request.getRequestURI(), ex);
                return;
            }
        }
        filterChain.doFilter(request, response);
    }
}
