package com.xinhis.hospital.service;

import lombok.RequiredArgsConstructor;
import com.xinhis.hospital.model.SysUser;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import java.util.HashSet;
import java.util.Set;

/**
 * 权限信息聚合服务。
 *
 * <p>负责按用户汇总角色权限与菜单权限，供认证和授权流程使用。</p>
 */
@Component
@RequiredArgsConstructor
public class SysPermissionService {
    private static final Logger log = LoggerFactory.getLogger(SysPermissionService.class);

    private final SysRoleService sysRoleService;

    private final SysMenuService sysMenuService;

    /**
     * 获取用户角色权限集合。
     *
     * @param user 登录用户
     * @return 角色权限集合
     */
    public Set<String> getRolePermission(SysUser user) {
        Set<String> roles = new HashSet<>();
        if (user.isAdmin()) {
            roles.add("admin");
        } else {
            roles.addAll(this.sysRoleService.selectRolePermissionByUserId(user.getUserId()));
        }
        log.debug("汇总用户角色权限完成，userId={}，isAdmin={}，roleCount={}", user.getUserId(), user.isAdmin(), roles.size());
        return roles;
    }

    /**
     * 获取用户菜单权限集合。
     *
     * @param user 登录用户
     * @return 菜单权限集合
     */
    public Set<String> getMenuPermission(SysUser user) {
        Set<String> perms = new HashSet<>();
        if (user.isAdmin()) {
            perms.add("*:*:*");
        } else {
            perms.addAll(this.sysMenuService.selectMenuPermsByUserId(user.getUserId()));
        }
        log.debug("汇总用户菜单权限完成，userId={}，isAdmin={}，permCount={}", user.getUserId(), user.isAdmin(), perms.size());
        return perms;
    }
}
