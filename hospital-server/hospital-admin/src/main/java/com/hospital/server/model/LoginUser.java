package com.hospital.server.model;

import com.fasterxml.jackson.annotation.JsonIgnore;
import lombok.Data;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Collection;
import java.util.Set;

/**
 * 后台登录用户上下文。
 *
 * <p>保存登录用户、Token、过期时间、登录环境和权限集合，并适配 Spring Security 的用户详情接口。</p>
 */
@Data
public class LoginUser implements UserDetails {
    private static final long serialVersionUID = 1;

    /** 登录 Token。 */
    private String token;

    /** 登录时间戳。 */
    private Long loginTime;

    /** Token 过期时间戳。 */
    private Long expireTime;

    /** 登录 IP 地址。 */
    private String ipaddr;

    /** 登录地点。 */
    private String loginLocation;

    /** 登录浏览器。 */
    private String browser;

    /** 登录操作系统。 */
    private String os;

    /** 当前用户权限标识集合。 */
    private Set<String> permissions;

    /** 系统用户信息。 */
    private SysUser user;

    /**
     * 默认构造函数，用于序列化和框架反射创建对象。
     */
    public LoginUser() {
    }

    /**
     * 根据系统用户和权限集合创建登录用户上下文。
     */
    public LoginUser(SysUser user, Set<String> permissions) {
        this.user = user;
        this.permissions = permissions;
    }

    /** 设置登录 Token，支持链式调用。 */
    public LoginUser setToken(final String token) {
        this.token = token;
        return this;
    }

    /** 设置登录时间，支持链式调用。 */
    public LoginUser setLoginTime(final Long loginTime) {
        this.loginTime = loginTime;
        return this;
    }

    /** 设置过期时间，支持链式调用。 */
    public LoginUser setExpireTime(final Long expireTime) {
        this.expireTime = expireTime;
        return this;
    }

    /** 设置登录 IP，支持链式调用。 */
    public LoginUser setIpaddr(final String ipaddr) {
        this.ipaddr = ipaddr;
        return this;
    }

    /** 设置登录地点，支持链式调用。 */
    public LoginUser setLoginLocation(final String loginLocation) {
        this.loginLocation = loginLocation;
        return this;
    }

    /** 设置登录浏览器，支持链式调用。 */
    public LoginUser setBrowser(final String browser) {
        this.browser = browser;
        return this;
    }

    /** 设置登录操作系统，支持链式调用。 */
    public LoginUser setOs(final String os) {
        this.os = os;
        return this;
    }

    /** 设置权限集合，支持链式调用。 */
    public LoginUser setPermissions(final Set<String> permissions) {
        this.permissions = permissions;
        return this;
    }

    /** 设置系统用户信息，支持链式调用。 */
    public LoginUser setUser(final SysUser user) {
        this.user = user;
        return this;
    }

    /**
     * 返回 Spring Security 认证使用的用户密码，序列化时忽略。
     */
    @Override // org.springframework.security.core.userdetails.UserDetails
    @JsonIgnore
    public String getPassword() {
        return this.user.getPassword();
    }

    /**
     * 返回 Spring Security 认证使用的用户名，序列化时忽略。
     */
    @Override // org.springframework.security.core.userdetails.UserDetails
    @JsonIgnore
    public String getUsername() {
        return this.user.getUserName();
    }

    /**
     * 当前系统不单独校验账号过期状态。
     */
    @Override // org.springframework.security.core.userdetails.UserDetails
    @JsonIgnore
    public boolean isAccountNonExpired() {
        return true;
    }

    /**
     * 当前系统不单独校验账号锁定状态。
     */
    @Override // org.springframework.security.core.userdetails.UserDetails
    @JsonIgnore
    public boolean isAccountNonLocked() {
        return true;
    }

    /**
     * 当前系统不单独校验凭证过期状态。
     */
    @Override // org.springframework.security.core.userdetails.UserDetails
    @JsonIgnore
    public boolean isCredentialsNonExpired() {
        return true;
    }

    /**
     * 当前系统不单独校验启用状态。
     */
    @Override // org.springframework.security.core.userdetails.UserDetails
    @JsonIgnore
    public boolean isEnabled() {
        return true;
    }

    /**
     * 返回 Spring Security 权限集合；当前认证流程通过权限标识集合自行维护。
     */
    @Override // org.springframework.security.core.userdetails.UserDetails
    @JsonIgnore
    public Collection<? extends GrantedAuthority> getAuthorities() {
        return null;
    }
}
