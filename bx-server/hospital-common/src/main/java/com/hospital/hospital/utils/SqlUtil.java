package com.hospital.server.utils;

import cn.hutool.core.lang.Validator;
import com.hospital.server.exception.BaseException;

/**
 * SQL 排序字段白名单校验工具。
 */
public class SqlUtil {
    public static String SQL_PATTERN = "[a-zA-Z0-9_\\ \\,\\.]+";

    /** 校验并返回 order by 字段，拒绝原始 SQL/用户输入片段。 */
    public static String escapeOrderBySql(String value) {
        if (Validator.isNotEmpty(value) && !isValidOrderBySql(value)) {
            throw new BaseException("参数不符合规范，不能进行查询");
        }
        return value;
    }

    /** 判断排序字段是否符合白名单规则。 */
    public static boolean isValidOrderBySql(String value) {
        return value.matches(SQL_PATTERN);
    }
}
