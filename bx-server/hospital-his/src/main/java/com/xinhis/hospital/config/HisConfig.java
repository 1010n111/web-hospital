package com.xinhis.hospital.config;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

import java.io.Serializable;
import java.util.Objects;

/**
 * HIS 外部化配置，绑定配置文件中的 {@code his.*} 属性。
 */
@ConfigurationProperties(prefix = "his")
@Component
public class HisConfig implements Serializable {
    /** HIS Feign 服务地址，由各环境配置文件注入，不在启动日志中输出。 */
    private String url;

    /** HIS 侧创建人标识，用于需要透传操作人的远程接口。 */
    private String createUserID;

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof HisConfig)) {
            return false;
        }
        HisConfig other = (HisConfig) o;
        if (!other.canEqual(this)) {
            return false;
        }
        Object this$url = getUrl();
        Object other$url = other.getUrl();
        if (this$url == null) {
            if (other$url != null) {
                return false;
            }
        } else if (!this$url.equals(other$url)) {
            return false;
        }
        Object this$createUserID = getCreateUserID();
        Object other$createUserID = other.getCreateUserID();
        return Objects.equals(this$createUserID, other$createUserID);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof HisConfig;
    }

    public int hashCode() {
        Object $url = getUrl();
        int result = (59) + ($url == null ? 43 : $url.hashCode());
        Object $createUserID = getCreateUserID();
        return (result * 59) + ($createUserID == null ? 43 : $createUserID.hashCode());
    }

    public String toString() {
        return "HisConfig(url=" + getUrl() + ", createUserID=" + getCreateUserID() + ")";
    }

    public String getUrl() {
        return this.url;
    }

    public void setUrl(final String url) {
        this.url = url;
    }

    public String getCreateUserID() {
        return this.createUserID;
    }

    public void setCreateUserID(final String createUserID) {
        this.createUserID = createUserID;
    }
}
