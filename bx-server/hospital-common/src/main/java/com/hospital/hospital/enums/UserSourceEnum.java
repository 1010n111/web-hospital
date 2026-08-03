package com.hospital.server.enums;

/**
 * 用户来源渠道枚举。
 */
public enum UserSourceEnum {
    WX_H5("公众号", 1),
    WX_MINI_APP("微信小程序", 2),
    ALI_MINI_APP("支付包小程序", 3);

    private final String name;
    private final Integer value;

    UserSourceEnum(String name, Integer value) {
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
