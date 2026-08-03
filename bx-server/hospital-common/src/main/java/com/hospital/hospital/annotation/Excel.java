package com.hospital.server.annotation;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/**
 * Excel 导入导出字段注解。
 * <p>
 * 用于描述实体字段与 Excel 列之间的映射关系，控制导出展示、导入解析、格式转换和校验提示等行为。
 * </p>
 */
@Target({ElementType.FIELD})
@Retention(RetentionPolicy.RUNTIME)
public @interface Excel {
    /**
     * 列排序，值越小越靠前。
     */
    int sort() default Integer.MAX_VALUE;

    /**
     * 列名称，导出时显示、导入时匹配的字段标题。
     */
    String name() default "";

    /**
     * 日期格式，控制日期类型字段的导入导出格式。
     */
    String dateFormat() default "";

    /**
     * 数据字典类型，用于字典值与显示值之间的转换。
     */
    String dictType() default "";

    /**
     * 自定义转换表达式，按“源值=目标值”格式处理导入导出转换。
     */
    String readConverterExp() default "";

    /**
     * 分隔符，用于多值字段的拆分与拼接。
     */
    String separator() default ",";

    /**
     * 数值小数位数，控制金额或小数类字段的精度。
     */
    int scale() default -1;

    /**
     * 小数舍入模式，对应 {@link java.math.BigDecimal} 的舍入策略值。
     */
    int roundingMode() default 6;

    /**
     * 单元格类型，控制导出时按数字、字符串或图片处理。
     */
    ColumnType cellType() default ColumnType.STRING;

    /**
     * 行高，控制导出单元格的显示高度。
     */
    double height() default 14.0d;

    /**
     * 列宽，控制导出单元格的显示宽度。
     */
    double width() default 16.0d;

    /**
     * 后缀，导出时追加到字段值后面显示。
     */
    String suffix() default "";

    /**
     * 默认值，导入时当单元格为空时使用。
     */
    String defaultValue() default "";

    /**
     * 提示信息，导入时用于提示用户填写规则或格式要求。
     */
    String prompt() default "";

    /**
     * 下拉候选项，导入时用于限制可选值。
     */
    String[] combo() default {};

    /**
     * 是否导出该字段。
     */
    boolean isExport() default true;

    /**
     * 目标属性路径，用于嵌套对象或关联对象字段映射。
     */
    String targetAttr() default "";

    /**
     * 是否统计汇总该列。
     */
    boolean isStatistics() default false;

    /**
     * 单元格对齐方式。
     */
    Align align() default Align.AUTO;

    /**
     * 生效类型，控制该配置仅导入、仅导出或两者都生效。
     */
    Type type() default Type.ALL;

    enum Align {
        AUTO(0),
        LEFT(1),
        CENTER(2),
        RIGHT(3);

        private final int value;

        Align(int value) {
            this.value = value;
        }

        public int value() {
            return this.value;
        }
    }

    enum Type {
        ALL(0),
        EXPORT(1),
        IMPORT(2);

        private final int value;

        Type(int value) {
            this.value = value;
        }

        public int value() {
            return this.value;
        }
    }

    enum ColumnType {
        NUMERIC(0),
        STRING(1),
        IMAGE(2);

        private final int value;

        ColumnType(int value) {
            this.value = value;
        }

        public int value() {
            return this.value;
        }
    }
}
