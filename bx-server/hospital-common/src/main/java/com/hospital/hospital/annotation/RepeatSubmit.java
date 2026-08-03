package com.hospital.server.annotation;

import java.lang.annotation.*;

/**
 * 防重复提交注解。
 * <p>
 * 用于标记需要做幂等/重复提交拦截的方法，避免用户短时间内重复触发同一操作。
 * </p>
 */
@Target({ElementType.METHOD})
@Inherited
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface RepeatSubmit {
}
