package com.hospital.server.core;

import java.util.Objects;

/**
 * Integer 判空辅助工具，将 null 和 0 统一视为无效值。
 */
public class IntHelper {
    /**
     * 判断整数是否为 null 或 0。
     */
    public static boolean isNull(Integer val) {
        return Objects.isNull(val) || val.intValue() == 0;
    }

    /**
     * 判断整数是否非 null 且不为 0。
     */
    public static boolean nonNull(Integer val) {
        return Objects.nonNull(val) && val.intValue() != 0;
    }
}
