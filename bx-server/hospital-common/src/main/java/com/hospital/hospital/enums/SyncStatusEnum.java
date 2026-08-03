package com.hospital.server.enums;

/**
 * 数据同步状态枚举。
 */
public enum SyncStatusEnum {
    INIT("未同步", 1),
    SUCCESS("同步成功", 2),
    FAIL("同步失败", 3);

    private final String name;
    private final Integer value;

    SyncStatusEnum(String name, Integer value) {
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
