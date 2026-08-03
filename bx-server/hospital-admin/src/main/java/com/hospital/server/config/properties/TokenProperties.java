package com.hospital.server.config.properties;

import com.hospital.server.constant.Constants;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

import java.util.Objects;

/**
 * Token 配置属性。
 *
 * <p>从 {@code token.*} 配置项读取请求头名称、签名密钥和过期时间。</p>
 */
@ConfigurationProperties(prefix = Constants.TOKEN)
@Component
public class TokenProperties {
    /** JWT 在请求中的请求头名称。 */
    private String header;

    /** JWT 签名和解析使用的密钥。 */
    private String secret;

    /** Token 有效期，单位以配置文件约定为准。 */
    private int expireTime;

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof TokenProperties)) {
            return false;
        }
        TokenProperties other = (TokenProperties) o;
        if (!other.canEqual(this) || getExpireTime() != other.getExpireTime()) {
            return false;
        }
        Object this$header = getHeader();
        Object other$header = other.getHeader();
        if (this$header == null) {
            if (other$header != null) {
                return false;
            }
        } else if (!this$header.equals(other$header)) {
            return false;
        }
        Object this$secret = getSecret();
        Object other$secret = other.getSecret();
        return Objects.equals(this$secret, other$secret);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof TokenProperties;
    }

    public int hashCode() {
        int result = (59) + getExpireTime();
        Object $header = getHeader();
        int result2 = (result * 59) + ($header == null ? 43 : $header.hashCode());
        Object $secret = getSecret();
        return (result2 * 59) + ($secret == null ? 43 : $secret.hashCode());
    }

    public String toString() {
        return "TokenProperties(header=" + getHeader() + ", secret=" + getSecret() + ", expireTime=" + getExpireTime() + ")";
    }

    public String getHeader() {
        return this.header;
    }

    public void setHeader(final String header) {
        this.header = header;
    }

    public String getSecret() {
        return this.secret;
    }

    public void setSecret(final String secret) {
        this.secret = secret;
    }

    public int getExpireTime() {
        return this.expireTime;
    }

    public void setExpireTime(final int expireTime) {
        this.expireTime = expireTime;
    }
}
