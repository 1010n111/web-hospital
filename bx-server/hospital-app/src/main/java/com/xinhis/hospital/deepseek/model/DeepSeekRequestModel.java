package com.xinhis.hospital.deepseek.model;

import lombok.Data;

import java.util.List;

/**
 * DeepSeek 请求体，包含模型、消息列表和是否流式返回等参数。
 */
@Data
public class DeepSeekRequestModel {
    /** 模型名称。 */
    private String model;
    /** 本次请求发送给模型的上下文消息。 */
    private List<DeepSeekMessage> messages;
    /** 是否使用流式响应。 */
    private Boolean stream;

    public DeepSeekRequestModel(final String model, final List<DeepSeekMessage> messages, final Boolean stream) {
        this.stream = false;
        this.model = model;
        this.messages = messages;
        this.stream = stream;
    }

    public DeepSeekRequestModel() {
        this.stream = false;
    }

    public static DeepSeekRequestModelBuilder builder() {
        return new DeepSeekRequestModelBuilder();
    }

    public static class DeepSeekRequestModelBuilder {
        private String model;
        private List<DeepSeekMessage> messages;
        private Boolean stream;

        DeepSeekRequestModelBuilder() {
        }

        public DeepSeekRequestModelBuilder model(final String model) {
            this.model = model;
            return this;
        }

        public DeepSeekRequestModelBuilder messages(final List<DeepSeekMessage> messages) {
            this.messages = messages;
            return this;
        }

        public DeepSeekRequestModelBuilder stream(final Boolean stream) {
            this.stream = stream;
            return this;
        }

        public DeepSeekRequestModel build() {
            return new DeepSeekRequestModel(this.model, this.messages, this.stream);
        }

        public String toString() {
            return "DeepSeekRequestModel.DeepSeekRequestModelBuilder(model=" + this.model + ", messages=" + this.messages + ", stream=" + this.stream + ")";
        }
    }

}
