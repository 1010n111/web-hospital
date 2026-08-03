package com.xinhis.hospital.deepseek.model;

import lombok.Data;

/**
 * DeepSeek 提示词 token 明细。
 */
@Data
public class PromptTokensDetails {
    /** 缓存命中的 token 数。 */
    private int cached_tokens;

    public PromptTokensDetails(final int cached_tokens) {
        this.cached_tokens = cached_tokens;
    }

    public PromptTokensDetails() {
    }

}
