package com.hospital.server.annotation;

import com.hospital.server.enums.BusinessType;
import com.hospital.server.enums.OperatorType;

import java.lang.annotation.*;

/**
 * 操作日志注解。
 * <p>
 * 标记需要记录业务操作的接口或参数，供审计、排障和行为追踪使用。
 * </p>
 */
@Target({ElementType.PARAMETER, ElementType.METHOD})
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface Log {
    /**
     * 日志标题，通常填写业务名称或操作名称。
     */
    String title() default "";

    /**
     * 业务类型，用于区分新增、修改、删除等操作场景。
     */
    BusinessType businessType() default BusinessType.OTHER;

    /**
     * 操作人类型，用于标识管理端、其他终端等来源。
     */
    OperatorType operatorType() default OperatorType.MANAGE;

    /**
     * 是否保存请求参数。
     * <p>
     * 仅在参数不包含敏感信息时开启；不要保存 token、患者身份信息、支付数据，
     * 也不要保存敏感接口的请求体，以免造成隐私和合规风险。
     * </p>
     */
    boolean isSaveRequestData() default true;
}
