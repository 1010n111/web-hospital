package com.hospital.server.config.security;

import io.jsonwebtoken.*;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.InputStream;
import java.security.KeyStore;
import java.security.PrivateKey;
import java.security.PublicKey;
import java.util.Date;
import java.util.Map;

public class JWTTokenHelper {
    private static final Logger logger = LogManager.getLogger(JWTTokenHelper.class);
    private static PrivateKey privateKey;
    private static PublicKey publicKey;

    static {
        privateKey = null;
        publicKey = null;
        // 兼容不同运行环境的密钥库类型，优先按 PKCS12 加载，失败后再尝试 JKS。
        loadKeyStore("PKCS12");
        if (privateKey == null || publicKey == null) {
            loadKeyStore("JKS");
        }
    }

    private static void loadKeyStore(String type) {
        try (InputStream inputStream = Thread.currentThread().getContextClassLoader().getResourceAsStream("jwt/hospital-app-jwt.jks")) {
            if (inputStream == null) {
                logger.error("Keystore file not found in classpath: jwt/hospital-app-jwt.jks");
                return;
            }
            KeyStore keyStore = KeyStore.getInstance(type);
            keyStore.load(inputStream, "mb7NE7qLaqfV".toCharArray());
            privateKey = (PrivateKey) keyStore.getKey("hospital-app-jwt", "mb7NE7qLaqfV".toCharArray());
            publicKey = keyStore.getCertificate("hospital-app-jwt").getPublicKey();
            logger.info("Successfully loaded keystore with type: {} and alias: hospital-app-jwt", type);
        } catch (Exception e) {
            logger.error("Failed to load keystore with type: {}", type, e);
            privateKey = null;
            publicKey = null;
        }
    }

    public static String generateToken(String subject, Map<String, Object> claims, Date expiration) {
        // 生成 JWT 时只使用私钥签名，不在日志中打印 claims 或 token 内容。
        return Jwts.builder().setClaims(claims).setSubject(subject).setExpiration(expiration).signWith(privateKey, SignatureAlgorithm.RS256).compact();
    }

    public static Claims parseToken(String token) {
        try {
            // 解析失败时只记录失败类型，避免原始 token 或 claims 泄露到日志。
            Claims claims = Jwts.parser().setSigningKey(publicKey).parseClaimsJws(token).getBody();
            return claims;
        } catch (ExpiredJwtException e) {
            logger.warn("[LOGIN] JWT Token 已过期");
            return null;
        } catch (MalformedJwtException e2) {
            logger.warn("[LOGIN] JWT Token 格式错误");
            return null;
        } catch (SignatureException e3) {
            logger.warn("[LOGIN] JWT Token 签名错误");
            return null;
        } catch (UnsupportedJwtException e4) {
            logger.warn("[LOGIN] JWT Token 不支持");
            return null;
        } catch (Exception e5) {
            logger.error("[LOGIN] JWT Token 解析签名异常", e5);
            return null;
        }
    }
}
