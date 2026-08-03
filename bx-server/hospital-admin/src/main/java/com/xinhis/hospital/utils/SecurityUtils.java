package com.xinhis.hospital.utils;

import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.model.LoginUser;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

/**
 * Spring Security 工具类。
 *
 * <p>封装当前登录用户、认证信息和密码加密校验等后台安全相关操作。</p>
 */
public class SecurityUtils {
    private static final Logger log = LoggerFactory.getLogger(SecurityUtils.class);

    /**
     * 获取当前登录用户名。
     */
    public static String getUsername() {
        try {
            return getLoginUser().getUsername();
        } catch (Exception e) {
            log.warn("获取当前登录用户名异常：{}", e.getMessage());
            throw new CustomException("获取用户账户异常", 401);
        }
    }

    /**
     * 获取当前登录用户上下文。
     */
    public static LoginUser getLoginUser() {
        try {
            return (LoginUser) getAuthentication().getPrincipal();
        } catch (Exception e) {
            log.warn("获取当前登录用户信息异常：{}", e.getMessage());
            throw new CustomException("获取用户信息异常", 401);
        }
    }

    /**
     * 获取当前 Spring Security 认证信息。
     */
    public static Authentication getAuthentication() {
        return SecurityContextHolder.getContext().getAuthentication();
    }

    /**
     * 使用 BCrypt 加密登录密码。
     */
    public static String encryptPassword(String password) {
        BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();
        return passwordEncoder.encode(password);
    }

    /**
     * 校验明文密码与密文密码是否匹配。
     */
    public static boolean matchesPassword(String rawPassword, String encodedPassword) {
        BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();
        return passwordEncoder.matches(rawPassword, encodedPassword);
    }

    /**
     * 判断用户是否为超级管理员。
     */
    public static boolean isAdmin(Long userId) {
        return userId != null && 1 == userId.longValue();
    }
}
