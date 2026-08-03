package com.xinhis.hospital.enums;

/**
 * 支付处理状态枚举。
 */
public enum PayStatusEnum {
    INIT("支付中", 0),
    SUCCESS("支付成功", 1),
    FAIL("支付失败", 2),
    CANCEL("已 取消/已超时", 3),
    REFUND("已退款", 4);

    private final String name;
    private final Integer value;

    PayStatusEnum(String name, Integer value) {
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
