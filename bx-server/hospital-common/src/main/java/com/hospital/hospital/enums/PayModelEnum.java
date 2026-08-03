package com.hospital.server.enums;

/**
 * 支付渠道类型枚举。
 */
public enum PayModelEnum {
    WXPAY("微信支付", 0),
    ALIPAY("支付宝支付", 1);

    private final String name;
    private final Integer value;

    PayModelEnum(String name, Integer value) {
        this.name = name;
        this.value = value;
    }

    public String getName() {
        return this.name;
    }

    public Integer getValue() {
        return this.value;
    }

}
