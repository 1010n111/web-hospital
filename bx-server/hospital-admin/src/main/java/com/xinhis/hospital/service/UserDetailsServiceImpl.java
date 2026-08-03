package com.xinhis.hospital.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.lang.Validator;
import com.xinhis.hospital.enums.UserStatus;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.model.LoginUser;
import com.xinhis.hospital.model.SysUser;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

/**
 * Spring Security 用户认证信息加载服务。
 */
@Service
@RequiredArgsConstructor
public class UserDetailsServiceImpl implements UserDetailsService {
    private static final Logger log = LoggerFactory.getLogger(UserDetailsServiceImpl.class);

    private final SysUserService sysUserService;

    private final SysPermissionService permissionService;

    /**
     * 根据用户名加载认证所需的用户信息。
     *
     * @param username 登录用户名
     * @return 认证用户详情
     * @throws UsernameNotFoundException 当用户不存在时抛出
     */
    @Override // org.springframework.security.core.userdetails.UserDetailsService
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        SysUser user = this.sysUserService.selectUserByUserName(username);
        if (Validator.isNull(user)) {
            log.warn("登录用户不存在");
            throw new UsernameNotFoundException("登录用户：" + username + " 不存在");
        }
        if (UserStatus.DELETED.getCode().equals(user.getDelFlag())) {
            log.warn("登录用户已删除，userId={}，delFlag={}", user.getUserId(), user.getDelFlag());
            throw new CustomException("对不起，您的账号：" + username + " 已被删除");
        }
        if (UserStatus.DISABLE.getCode().equals(user.getStatus())) {
            log.warn("登录用户已停用，userId={}，status={}", user.getUserId(), user.getStatus());
            throw new CustomException("对不起，您的账号：" + username + " 已停用");
        }
        return createLoginUser(user);
    }

    /**
     * 构建登录用户对象。
     *
     * @param user 系统用户
     * @return 登录用户详情
     */
    public UserDetails createLoginUser(SysUser user) {
        return new LoginUser(user, this.permissionService.getMenuPermission(user));
    }
}
