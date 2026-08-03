package com.xinhis.hospital.deepseek.model;

import lombok.Data;

/**
 * DeepSeek token 使用统计。
 */
@Data
public class DeepSeekUsage {
    /** 提示词 token 数。 */
    private int prompt_tokens;
    /** 回复 token 数。 */
    private int completion_tokens;
    /** 总 token 数。 */
    private int total_tokens;
    /** 提示词 token 明细。 */
    private PromptTokensDetails prompt_tokens_details;
    /** 命中缓存的提示词 token 数。 */
    private int prompt_cache_hit_tokens;
    /** 未命中缓存的提示词 token 数。 */
    private int prompt_cache_miss_tokens;

    public DeepSeekUsage(final int prompt_tokens, final int completion_tokens, final int total_tokens, final PromptTokensDetails prompt_tokens_details, final int prompt_cache_hit_tokens, final int prompt_cache_miss_tokens) {
        this.prompt_tokens = prompt_tokens;
        this.completion_tokens = completion_tokens;
        this.total_tokens = total_tokens;
        this.prompt_tokens_details = prompt_tokens_details;
        this.prompt_cache_hit_tokens = prompt_cache_hit_tokens;
        this.prompt_cache_miss_tokens = prompt_cache_miss_tokens;
    }

    public DeepSeekUsage() {
    }

}
