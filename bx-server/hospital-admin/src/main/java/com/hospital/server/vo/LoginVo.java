package com.hospital.server.vo;

import lombok.Data;

/**
 * 后台登录参数视图对象。
 */
@Data
public class LoginVo {
    /** 登录用户名。 */
    private String username;

    /** 登录密码。 */
    private String password;

    /** 验证码。 */
    private String code;

    /** 验证码唯一标识。 */
    private String uuid = "";

}
