package com.hospital.server.annotation;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/**
 * Excel 多配置容器注解。
 * <p>
 * 用于在同一字段上组合多个 {@link Excel} 配置，便于同时支持不同导入/导出场景。
 * </p>
 */
@Target({ElementType.FIELD})
@Retention(RetentionPolicy.RUNTIME)
public @interface Excels {
    /**
     * 该字段关联的多个 Excel 配置。
     */
    Excel[] value();
}
