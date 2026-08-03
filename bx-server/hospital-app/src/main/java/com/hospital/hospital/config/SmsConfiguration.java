package com.hospital.server.config;

import org.apache.commons.lang3.StringUtils;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.annotation.PostConstruct;
import java.util.Objects;

/**
 * 腾讯云短信配置，绑定 tencent.sms 前缀下的短信发送参数。
 */
@ConfigurationProperties(prefix = "tencent.sms")
@Configuration
public class SmsConfiguration {
    private static final Logger log = LoggerFactory.getLogger(SmsConfiguration.class);

    private String secretId;
    private String secretKey;
    private String sdkAppId;
    private String signName;
    private String templateId;

    /**
     * 配置绑定完成后记录关键项是否已配置，避免在日志中暴露密钥原文。
     */
    @PostConstruct
    public void init() {
        log.info("腾讯云短信配置加载完成, secretIdConfigured: {}, secretKeyConfigured: {}, sdkAppIdConfigured: {}, signNameConfigured: {}, templateIdConfigured: {}",
                StringUtils.isNotBlank(this.secretId),
                StringUtils.isNotBlank(this.secretKey),
                StringUtils.isNotBlank(this.sdkAppId),
                StringUtils.isNotBlank(this.signName),
                StringUtils.isNotBlank(this.templateId));
    }

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof SmsConfiguration)) {
            return false;
        }
        SmsConfiguration other = (SmsConfiguration) o;
        if (!other.canEqual(this)) {
            return false;
        }
        Object this$secretId = getSecretId();
        Object other$secretId = other.getSecretId();
        if (this$secretId == null) {
            if (other$secretId != null) {
                return false;
            }
        } else if (!this$secretId.equals(other$secretId)) {
            return false;
        }
        Object this$secretKey = getSecretKey();
        Object other$secretKey = other.getSecretKey();
        if (this$secretKey == null) {
            if (other$secretKey != null) {
                return false;
            }
        } else if (!this$secretKey.equals(other$secretKey)) {
            return false;
        }
        Object this$sdkAppId = getSdkAppId();
        Object other$sdkAppId = other.getSdkAppId();
        if (this$sdkAppId == null) {
            if (other$sdkAppId != null) {
                return false;
            }
        } else if (!this$sdkAppId.equals(other$sdkAppId)) {
            return false;
        }
        Object this$signName = getSignName();
        Object other$signName = other.getSignName();
        if (this$signName == null) {
            if (other$signName != null) {
                return false;
            }
        } else if (!this$signName.equals(other$signName)) {
            return false;
        }
        Object this$templateId = getTemplateId();
        Object other$templateId = other.getTemplateId();
        return Objects.equals(this$templateId, other$templateId);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof SmsConfiguration;
    }

    public int hashCode() {
        Object $secretId = getSecretId();
        int result = (59) + ($secretId == null ? 43 : $secretId.hashCode());
        Object $secretKey = getSecretKey();
        int result2 = (result * 59) + ($secretKey == null ? 43 : $secretKey.hashCode());
        Object $sdkAppId = getSdkAppId();
        int result3 = (result2 * 59) + ($sdkAppId == null ? 43 : $sdkAppId.hashCode());
        Object $signName = getSignName();
        int result4 = (result3 * 59) + ($signName == null ? 43 : $signName.hashCode());
        Object $templateId = getTemplateId();
        return (result4 * 59) + ($templateId == null ? 43 : $templateId.hashCode());
    }

    public String toString() {
        return "SmsConfiguration(secretId=" + getSecretId() + ", secretKey=" + getSecretKey() + ", sdkAppId=" + getSdkAppId() + ", signName=" + getSignName() + ", templateId=" + getTemplateId() + ")";
    }

    public String getSecretId() {
        return this.secretId;
    }

    public void setSecretId(final String secretId) {
        this.secretId = secretId;
    }

    public String getSecretKey() {
        return this.secretKey;
    }

    public void setSecretKey(final String secretKey) {
        this.secretKey = secretKey;
    }

    public String getSdkAppId() {
        return this.sdkAppId;
    }

    public void setSdkAppId(final String sdkAppId) {
        this.sdkAppId = sdkAppId;
    }

    public String getSignName() {
        return this.signName;
    }

    public void setSignName(final String signName) {
        this.signName = signName;
    }

    public String getTemplateId() {
        return this.templateId;
    }

    public void setTemplateId(final String templateId) {
        this.templateId = templateId;
    }
}
