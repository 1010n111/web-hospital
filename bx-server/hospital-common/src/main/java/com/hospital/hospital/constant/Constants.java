package com.hospital.server.constant;

/**
 * 通用常量定义。
 */
public class Constants {
    /** 编码名称：UTF-8。 */
    public static final String UTF8 = "UTF-8";
    /** 编码名称：GBK。 */
    public static final String GBK = "GBK";
    /** HTTP 协议前缀。 */
    public static final String HTTP = "http://";
    /** HTTPS 协议前缀。 */
    public static final String HTTPS = "https://";
    /** 统一成功标识。 */
    public static final String SUCCESS = "0";
    /** 统一失败标识。 */
    public static final String FAIL = "1";
    /** 登录成功提示。 */
    public static final String LOGIN_SUCCESS = "Success";
    /** 退出登录提示。 */
    public static final String LOGOUT = "Logout";
    /** 登录失败提示。 */
    public static final String LOGIN_FAIL = "Error";
    /** 验证码 Redis 前缀。 */
    public static final String CAPTCHA_CODE_KEY = "captcha_codes:";
    /** 登录令牌 Redis 前缀，表示存储键名，不能记录实际值。 */
    public static final String LOGIN_TOKEN_KEY = "login_tokens:";
    /** 重复提交校验 Redis 前缀，表示存储键名，不能记录实际值。 */
    public static final String REPEAT_SUBMIT_KEY = "repeat_submit:";
    /** 验证码默认过期分钟数。 */
    public static final Integer CAPTCHA_EXPIRATION = 3;
    /** 请求中的 token 参数名，属于头/参数名，不能记录实际值。 */
    public static final String TOKEN = "token";
    /** Bearer 令牌前缀，属于头部值前缀，不能记录实际值。 */
    public static final String TOKEN_PREFIX = "Bearer ";
    /** 登录用户缓存键，表示存储键名，不能记录实际值。 */
    public static final String LOGIN_USER_KEY = "login_user_key";
    /** JWT 用户 ID claim 名称，不能记录实际值。 */
    public static final String JWT_USERID = "userid";
    /** JWT 用户名 claim 名称，不能记录实际值。 */
    public static final String JWT_USERNAME = "sub";
    /** JWT 头像 claim 名称，不能记录实际值。 */
    public static final String JWT_AVATAR = "avatar";
    /** JWT 创建时间 claim 名称，不能记录实际值。 */
    public static final String JWT_CREATED = "created";
    /** JWT 权限 claim 名称，不能记录实际值。 */
    public static final String JWT_AUTHORITIES = "authorities";
    /** 系统配置 Redis 前缀。 */
    public static final String SYS_CONFIG_KEY = "sys_config:";
    /** 系统字典 Redis 前缀。 */
    public static final String SYS_DICT_KEY = "sys_dict:";
    /** 静态资源访问前缀。 */
    public static final String RESOURCE_PREFIX = "/image";
    /** 页码参数名。 */
    public static final String PAGE_NUM = "pageNum";
    /** 每页条数参数名。 */
    public static final String PAGE_SIZE = "pageSize";
    /** 默认页码。 */
    public static final int DEFAULT_PAGE_NUM = 1;
    /** 默认每页条数。 */
    public static final int DEFAULT_PAGE_SIZE = 10;
    /** 微信 openid Redis 前缀，表示存储键名，不能记录实际值。 */
    public static final String OPEN_ID_KEY = "openid:";
}
