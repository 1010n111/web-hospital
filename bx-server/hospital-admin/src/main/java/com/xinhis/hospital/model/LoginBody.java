package com.xinhis.hospital.model;

import lombok.Data;

/**
 * 后台登录请求参数。
 */
@Data
public class LoginBody {
    /** 登录用户名。 */
    private String username;

    /** 登录密码。 */
    private String password;

    /** 验证码。 */
    private String code;

    /** 验证码唯一标识。 */
    private String uuid = "";

    /**
     * 设置登录用户名，支持链式调用。
     */
    public LoginBody setUsername(final String username) {
        this.username = username;
        return this;
    }

    /**
     * 设置登录密码，支持链式调用。
     */
    public LoginBody setPassword(final String password) {
        this.password = password;
        return this;
    }

    /**
     * 设置验证码，支持链式调用。
     */
    public LoginBody setCode(final String code) {
        this.code = code;
        return this;
    }

    /**
     * 设置验证码唯一标识，支持链式调用。
     */
    public LoginBody setUuid(final String uuid) {
        this.uuid = uuid;
        return this;
    }

}
