package com.xinhis.hospital.enums;

/**
 * AI 业务类型枚举。
 */
public enum BizTypeEnum {
    message("Ai对话", "1"),
    analyze("检查分析", "2");

    private final String name;
    private final String value;

    BizTypeEnum(String name, String value) {
        this.name = name;
        this.value = value;
    }

    public String getName() {
        return this.name;
    }

    public String getValue() {
        return this.value;
    }
}
