package com.hospital.server.core;

/**
 * 应用通用常量，集中维护 JWT 中自定义声明字段名。
 */
public interface Constants {
    /** JWT 中的用户 ID 字段。 */
    String JWT_CLAIM_USER_ID = "a";
    /** JWT 中的微信 OpenID 字段。 */
    String JWT_CLAIM_OPEN_ID = "b";
    /** JWT 中的用户类型字段。 */
    String JWT_CLAIM_TYPE_ID = "c";
    /** JWT 中的医院 ID 字段。 */
    String JWT_CLAIM_HOSPITAL_ID = "d";
    /** JWT 中的会话密钥字段。 */
    String JWT_CLAIM_SESSION_KEY = "f";
    /** JWT 中的用户唯一标识字段。 */
    String JWT_CLAIM_UUID = "u";
}
