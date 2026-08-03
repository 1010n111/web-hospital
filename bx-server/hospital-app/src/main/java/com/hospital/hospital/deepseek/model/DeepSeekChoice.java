package com.hospital.server.deepseek.model;

import lombok.Data;

/**
 * DeepSeek 返回的候选结果，非流式使用 message，流式使用 delta。
 */
@Data
public class DeepSeekChoice {
    /** 候选结果序号。 */
    private int index;
    /** 非流式响应的完整消息。 */
    private DeepSeekMessage message;
    /** 流式响应的增量消息。 */
    private DeepSeekStreamMessage delta;
    /** 概率日志信息。 */
    private String logprobs;
    /** 结束原因。 */
    private String finish_reason;

    public DeepSeekChoice(final int index, final DeepSeekMessage message, final DeepSeekStreamMessage delta, final String logprobs, final String finish_reason) {
        this.index = index;
        this.message = message;
        this.delta = delta;
        this.logprobs = logprobs;
        this.finish_reason = finish_reason;
    }

    public DeepSeekChoice() {
    }

}
