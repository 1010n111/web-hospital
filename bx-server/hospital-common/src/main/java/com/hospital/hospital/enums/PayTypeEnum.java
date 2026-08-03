package com.hospital.server.enums;

/**
 * 支付业务类型枚举。
 */
public enum PayTypeEnum {
    OUTPATIENT("门诊缴费", 1),
    INPATIENT("住院缴费", 2),
    REG("挂号缴费", 3),
    CHECK("体检缴费", 4);

    private final String name;
    private final Integer value;

    PayTypeEnum(String name, Integer value) {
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
