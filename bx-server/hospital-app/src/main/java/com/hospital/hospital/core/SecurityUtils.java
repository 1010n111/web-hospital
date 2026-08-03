package com.hospital.server.core;

import com.hospital.server.config.security.User;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;

import java.util.Objects;

/**
 * Spring Security 上下文工具类，用于获取当前登录用户。
 */
public class SecurityUtils {
    private static final Logger log = LoggerFactory.getLogger(SecurityUtils.class);

    /**
     * 获取当前登录用户，未登录时抛出 401 业务异常。
     */
    public static User getAuthenticationUser() {
        return getAuthenticationUser(true);
    }

    /**
     * 获取当前登录用户，可按 safe 参数控制未登录时是否抛出异常。
     */
    public static User getAuthenticationUser(boolean safe) {
        ServiceException exception = new ServiceException("当前用户未登录", null).code(401);
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (Objects.isNull(authentication) && safe) {
            log.warn("获取当前用户失败：认证上下文为空");
            throw exception;
        }
        User user = (User) authentication.getPrincipal();
        if (Objects.isNull(user) && safe) {
            log.warn("获取当前用户失败：认证主体为空");
            throw exception;
        }
        return user;
    }
}
