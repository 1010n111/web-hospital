package com.xinhis.hospital.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.lang.Validator;
import cn.hutool.core.util.IdUtil;
import cn.hutool.http.useragent.UserAgent;
import cn.hutool.http.useragent.UserAgentUtil;
import com.xinhis.hospital.config.properties.TokenProperties;
import com.xinhis.hospital.constant.Constants;
import com.xinhis.hospital.model.LoginUser;
import com.xinhis.hospital.utils.AddressUtils;
import com.xinhis.hospital.utils.IpUtils;
import com.xinhis.hospital.utils.RedisCache;
import com.xinhis.hospital.utils.ServletUtils;
import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

import javax.servlet.http.HttpServletRequest;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/**
 * 后台 Token 服务，负责 JWT 签发、Redis 会话缓存和临期自动续期。
 */
@Component
@RequiredArgsConstructor
public class TokenService {
    protected static final long MILLIS_SECOND = 1000;
    protected static final long MILLIS_MINUTE = 60000;
    private static final Logger log = LoggerFactory.getLogger(TokenService.class);
    private static final Long MILLIS_MINUTE_TEN = 1200000L;
    private final RedisCache redisCache;
    private final TokenProperties tokenProperties;

    /**
     * 从请求头解析登录用户；不记录请求头、JWT 或 Redis 会话 key。
     */
    public LoginUser getLoginUser(HttpServletRequest request) {
        String token = getToken(request);
        if (Validator.isNotEmpty(token)) {
            Claims claims = parseToken(token);
            String uuid = (String) claims.get(Constants.LOGIN_USER_KEY);
            String userKey = getTokenKey(uuid);
            LoginUser user = this.redisCache.getCacheObject(userKey);
            return user;
        }
        return null;
    }

    public void setLoginUser(LoginUser loginUser) {
        if (Validator.isNotNull(loginUser) && Validator.isNotEmpty(loginUser.getToken())) {
            refreshToken(loginUser);
        }
    }

    /**
     * 删除 Redis 中的登录态，入参是内部 uuid，不输出到日志。
     */
    public void delLoginUser(String token) {
        if (Validator.isNotEmpty(token)) {
            String userKey = getTokenKey(token);
            this.redisCache.deleteObject(userKey);
            log.info("后台登录态已删除");
        }
    }

    /**
     * 创建登录 token 并缓存登录用户信息；日志仅记录 userId 和过期分钟数。
     */
    public String createToken(LoginUser loginUser) {
        String token = IdUtil.fastUUID();
        loginUser.setToken(token);
        setUserAgent(loginUser);
        refreshToken(loginUser);
        Map<String, Object> claims = new HashMap<>();
        claims.put(Constants.LOGIN_USER_KEY, token);
        log.info("创建后台登录凭证，userId={}，expireMinutes={}", loginUser.getUser().getUserId(), this.tokenProperties.getExpireTime());
        return createToken(claims);
    }

    /**
     * 检查 token 剩余有效期，临近过期时刷新 Redis 登录态。
     */
    public void verifyToken(LoginUser loginUser) {
        long expireTime = loginUser.getExpireTime().longValue();
        long currentTime = System.currentTimeMillis();
        if (expireTime - currentTime <= MILLIS_MINUTE_TEN.longValue()) {
            refreshToken(loginUser);
        }
    }

    /**
     * 刷新 Redis 登录态过期时间，不记录 token 值或 Redis key。
     */
    public void refreshToken(LoginUser loginUser) {
        loginUser.setLoginTime(Long.valueOf(System.currentTimeMillis()));
        loginUser.setExpireTime(Long.valueOf(loginUser.getLoginTime().longValue() + (((long) this.tokenProperties.getExpireTime()) * 60000)));
        String userKey = getTokenKey(loginUser.getToken());
        this.redisCache.setCacheObject(userKey, loginUser, Integer.valueOf(this.tokenProperties.getExpireTime()), TimeUnit.MINUTES);
        log.debug("刷新后台登录态，userId={}，expireMinutes={}", loginUser.getUser().getUserId(), this.tokenProperties.getExpireTime());
    }

    /**
     * 记录浏览器、操作系统和登录地区等审计信息，不影响认证结果。
     */
    public void setUserAgent(LoginUser loginUser) {
        UserAgent userAgent = UserAgentUtil.parse(ServletUtils.getRequest().getHeader("User-Agent"));
        String ip = IpUtils.getIpAddr(ServletUtils.getRequest());
        loginUser.setIpaddr(ip);
        loginUser.setLoginLocation(AddressUtils.getRealAddressByIP(ip));
        loginUser.setBrowser(userAgent.getBrowser().getName());
        loginUser.setOs(userAgent.getOs().getName());
    }

    private String createToken(Map<String, Object> claims) {
        String token = Jwts.builder().setClaims(claims).signWith(SignatureAlgorithm.HS512, this.tokenProperties.getSecret()).compact();
        return token;
    }

    private Claims parseToken(String token) {
        return Jwts.parser().setSigningKey(this.tokenProperties.getSecret()).parseClaimsJws(token).getBody();
    }

    public String getUsernameFromToken(String token) {
        Claims claims = parseToken(token);
        return claims.getSubject();
    }

    private String getToken(HttpServletRequest request) {
        String token = request.getHeader(this.tokenProperties.getHeader());
        if (Validator.isNotEmpty(token) && token.startsWith(Constants.TOKEN_PREFIX)) {
            token = token.replace(Constants.TOKEN_PREFIX, "");
        }
        return token;
    }

    private String getTokenKey(String uuid) {
        return Constants.LOGIN_TOKEN_KEY + uuid;
    }
}
