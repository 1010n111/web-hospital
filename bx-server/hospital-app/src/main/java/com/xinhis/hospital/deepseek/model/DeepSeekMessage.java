package com.xinhis.hospital.deepseek.model;

import lombok.Data;

/**
 * DeepSeek 对话消息，表示 user、assistant 或 system 的完整消息内容。
 */
@Data
public class DeepSeekMessage {
    /** 消息角色。 */
    private String role;
    /** 消息内容。 */
    private String content;

    public DeepSeekMessage(final String role, final String content) {
        this.role = role;
        this.content = content;
    }

    public DeepSeekMessage() {
    }

    public static DeepSeekMessageBuilder builder() {
        return new DeepSeekMessageBuilder();
    }

    public static class DeepSeekMessageBuilder {
        private String role;
        private String content;

        DeepSeekMessageBuilder() {
        }

        public DeepSeekMessageBuilder role(final String role) {
            this.role = role;
            return this;
        }

        public DeepSeekMessageBuilder content(final String content) {
            this.content = content;
            return this;
        }

        public DeepSeekMessage build() {
            return new DeepSeekMessage(this.role, this.content);
        }

        public String toString() {
            return "DeepSeekMessage.DeepSeekMessageBuilder(role=" + this.role + ", content=" + this.content + ")";
        }
    }

}
