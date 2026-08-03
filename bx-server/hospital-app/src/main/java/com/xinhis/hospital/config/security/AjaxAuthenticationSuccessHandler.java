package com.xinhis.hospital.config.security;

import com.xinhis.hospital.config.servlet.ResponseHelper;
import com.xinhis.hospital.core.Constants;
import com.xinhis.hospital.mapper.UserMapper;
import com.xinhis.hospital.utils.RedisCache;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.web.authentication.AuthenticationSuccessHandler;
import org.springframework.stereotype.Component;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.HashMap;
import java.util.Map;

@Component
public class AjaxAuthenticationSuccessHandler implements AuthenticationSuccessHandler {
    private static final Logger log = LoggerFactory.getLogger(AjaxAuthenticationSuccessHandler.class);

    private final UserMapper userMapper;

    @Autowired
    private RedisCache redisCache;

    public AjaxAuthenticationSuccessHandler(UserMapper userMapper) {
        this.userMapper = userMapper;
    }

    @Override // org.springframework.security.web.authentication.AuthenticationSuccessHandler
    public void onAuthenticationSuccess(HttpServletRequest request, HttpServletResponse response, Authentication authentication) {
        User user = (User) authentication.getPrincipal();
        // JWT 仅保存服务端识别登录态所需字段，token 本身不输出到日志。
        Map<String, Object> claims = new HashMap<>();
        claims.put("a", user.getUserId());
        claims.put("b", user.getOpenid());
        claims.put("f", user.getSessionKey());
        claims.put("c", user.getTypeId());
        claims.put("d", user.getHospitalId());
        claims.put(Constants.JWT_CLAIM_UUID, user.getUuid());
        com.xinhis.hospital.model.User user1 = this.userMapper.selectById(user.getUserId());
        String jwtToken = JWTTokenHelper.generateToken("HOSPITAL_APP", claims, null);
        HashMap map = new HashMap();
        map.put(com.xinhis.hospital.constant.Constants.TOKEN, jwtToken);
        map.put("uuid", user.getUuid());
        map.put("userId", -1);
        map.put("openid", user.getOpenid());
        map.put("sessionKey", user.getSessionKey());
        map.put("typeId", user.getTypeId());
        map.put("name", user1.getNickname());
        // Redis 中保存 uuid 与用户ID的绑定，用于后续 JWT 登录态校验。
        this.redisCache.setCacheObject("jwt-token:" + user.getUuid(), user.getUserId());
        log.info("登录成功响应已生成，typeId:{}，hospitalId:{}", user.getTypeId(), user.getHospitalId());
        ResponseHelper.succeed().data(map).write(response, "application/json");
    }
}
