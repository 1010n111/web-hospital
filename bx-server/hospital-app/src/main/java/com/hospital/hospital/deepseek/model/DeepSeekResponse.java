package com.hospital.server.deepseek.model;

import lombok.Data;

import java.util.List;

/**
 * DeepSeek 接口响应体，兼容非流式响应和流式分片响应。
 */
@Data
public class DeepSeekResponse {
    /** 响应唯一标识。 */
    private String id;
    /** 响应对象类型。 */
    private String object;
    /** 响应创建时间戳。 */
    private long created;
    /** 实际使用的模型名称。 */
    private String model;
    /** 模型生成结果列表。 */
    private List<DeepSeekChoice> choices;
    /** token 使用统计。 */
    private DeepSeekUsage usage;
    /** 系统指纹。 */
    private String system_fingerprint;

    public DeepSeekResponse(final String id, final String object, final long created, final String model, final List<DeepSeekChoice> choices, final DeepSeekUsage usage, final String system_fingerprint) {
        this.id = id;
        this.object = object;
        this.created = created;
        this.model = model;
        this.choices = choices;
        this.usage = usage;
        this.system_fingerprint = system_fingerprint;
    }

    public DeepSeekResponse() {
    }

}
