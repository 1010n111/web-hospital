package com.xinhis.hospital.config;

import lombok.Getter;
import lombok.Setter;
import org.apache.commons.lang3.StringUtils;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Configuration;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.annotation.PostConstruct;
import java.util.Objects;

/**
 * 问卷相关配置，绑定 question 前缀下的提示文案。
 */
@Setter
@Getter
@ConfigurationProperties(prefix = "question")
@Configuration
public class QuestionConfig {
    private static final Logger log = LoggerFactory.getLogger(QuestionConfig.class);

    private String message;

    /**
     * 配置绑定完成后记录加载状态，不输出具体文案内容。
     */
    @PostConstruct
    public void init() {
        log.info("问卷配置加载完成, messageConfigured: {}", StringUtils.isNotBlank(this.message));
    }

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof QuestionConfig)) {
            return false;
        }
        QuestionConfig other = (QuestionConfig) o;
        if (!other.canEqual(this)) {
            return false;
        }
        Object this$message = getMessage();
        Object other$message = other.getMessage();
        return Objects.equals(this$message, other$message);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof QuestionConfig;
    }

    public int hashCode() {
        Object $message = getMessage();
        int result = (59) + ($message == null ? 43 : $message.hashCode());
        return result;
    }

    public String toString() {
        return "QuestionConfig(message=" + getMessage() + ")";
    }

}
