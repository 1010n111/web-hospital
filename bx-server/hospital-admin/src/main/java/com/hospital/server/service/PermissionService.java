package com.hospital.server.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.lang.Validator;
import cn.hutool.core.util.StrUtil;
import com.hospital.server.model.LoginUser;
import com.hospital.server.model.SysRole;
import com.hospital.server.utils.ServletUtils;
import org.springframework.stereotype.Service;

import java.util.Set;

/**
 * Spring Security 表达式权限服务，供注解和页面按钮权限判断调用。
 */
@Service("ss")
@RequiredArgsConstructor
public class PermissionService {
    private static final String ALL_PERMISSION = "*:*:*";
    private static final String SUPER_ADMIN = "admin";
    private static final String ROLE_DELIMETER = ",";
    private static final String PERMISSION_DELIMETER = ",";

    private final TokenService tokenService;

    /**
     * 判断当前登录用户是否拥有指定权限标识，支持超级权限通配符。
     */
    public boolean hasPermi(String permission) {
        if (Validator.isEmpty(permission)) {
            return false;
        }
        LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
        if (Validator.isNull(loginUser) || Validator.isEmpty(loginUser.getPermissions())) {
            return false;
        }
        return hasPermissions(loginUser.getPermissions(), permission);
    }

    public boolean lacksPermi(String permission) {
        return !hasPermi(permission);
    }

    /**
     * 判断当前登录用户是否拥有逗号分隔权限集合中的任意一个权限。
     */
    public boolean hasAnyPermi(String permissions) {
        if (Validator.isEmpty(permissions)) {
            return false;
        }
        LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
        if (Validator.isNull(loginUser) || Validator.isEmpty(loginUser.getPermissions())) {
            return false;
        }
        Set<String> authorities = loginUser.getPermissions();
        for (String permission : permissions.split(",")) {
            if (permission != null && hasPermissions(authorities, permission)) {
                return true;
            }
        }
        return false;
    }

    /**
     * 判断当前登录用户是否拥有指定角色，超级管理员角色直接放行。
     */
    public boolean hasRole(String role) {
        if (Validator.isEmpty(role)) {
            return false;
        }
        LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
        if (Validator.isNull(loginUser) || Validator.isEmpty(loginUser.getUser().getRoles())) {
            return false;
        }
        for (SysRole sysRole : loginUser.getUser().getRoles()) {
            String roleKey = sysRole.getRoleKey();
            if (SUPER_ADMIN.equals(roleKey) || roleKey.equals(StrUtil.trim(role))) {
                return true;
            }
        }
        return false;
    }

    public boolean lacksRole(String role) {
        return !hasRole(role);
    }

    /**
     * 判断当前登录用户是否拥有逗号分隔角色集合中的任意一个角色。
     */
    public boolean hasAnyRoles(String roles) {
        if (Validator.isEmpty(roles)) {
            return false;
        }
        LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
        if (Validator.isNull(loginUser) || Validator.isEmpty(loginUser.getUser().getRoles())) {
            return false;
        }
        for (String role : roles.split(",")) {
            if (hasRole(role)) {
                return true;
            }
        }
        return false;
    }

    private boolean hasPermissions(Set<String> permissions, String permission) {
        return permissions.contains(ALL_PERMISSION) || permissions.contains(StrUtil.trim(permission));
    }
}
