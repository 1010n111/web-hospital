package com.hospital.server.deepseek.model;

import lombok.Data;

/**
 * DeepSeek 流式响应中的增量消息。
 */
@Data
public class DeepSeekStreamMessage {
    /** 增量消息角色。 */
    private String role;
    /** 本次分片返回的增量内容。 */
    private String content;

    public DeepSeekStreamMessage(final String role, final String content) {
        this.role = role;
        this.content = content;
    }

    public DeepSeekStreamMessage() {
    }

    public static DeepSeekStreamMessageBuilder builder() {
        return new DeepSeekStreamMessageBuilder();
    }

    public static class DeepSeekStreamMessageBuilder {
        private String role;
        private String content;

        DeepSeekStreamMessageBuilder() {
        }

        public DeepSeekStreamMessageBuilder role(final String role) {
            this.role = role;
            return this;
        }

        public DeepSeekStreamMessageBuilder content(final String content) {
            this.content = content;
            return this;
        }

        public DeepSeekStreamMessage build() {
            return new DeepSeekStreamMessage(this.role, this.content);
        }

        public String toString() {
            return "DeepSeekStreamMessage.DeepSeekStreamMessageBuilder(role=" + this.role + ", content=" + this.content + ")";
        }
    }

}
