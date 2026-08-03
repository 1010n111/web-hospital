package com.xinhis.hospital.exception;

import cn.hutool.core.lang.Validator;
import com.xinhis.hospital.utils.MessageUtils;

public class BaseException extends RuntimeException {
    private static final long serialVersionUID = 1;
    /** 模块标识，仅用于定位异常来源。 */
    private final String module;
    /** 国际化消息码，仅用于组装错误信息。 */
    private final String code;
    /** 消息参数，仅用于渲染错误上下文。 */
    private final Object[] args;
    /** 默认错误信息，仅在消息码无法解析时返回。 */
    private final String defaultMessage;

    /**
     * 创建基础异常，仅保存错误上下文。
     * 异常日志应由 controller/service 边界统一处理，避免在构造器中记录用户或 HIS 数据。
     */
    public BaseException(String module, String code, Object[] args, String defaultMessage) {
        this.module = module;
        this.code = code;
        this.args = args;
        this.defaultMessage = defaultMessage;
    }

    /** 创建基础异常，仅保存模块、消息码和参数。 */
    public BaseException(String module, String code, Object[] args) {
        this(module, code, args, null);
    }

    /** 创建基础异常，仅保存模块和默认错误信息。 */
    public BaseException(String module, String defaultMessage) {
        this(module, null, null, defaultMessage);
    }

    /** 创建基础异常，仅保存消息码和参数。 */
    public BaseException(String code, Object[] args) {
        this(null, code, args, null);
    }

    /** 创建基础异常，仅保存默认错误信息。 */
    public BaseException(String defaultMessage) {
        this(null, null, null, defaultMessage);
    }

    /**
     * 返回组装后的错误信息。
     * 仅用于传递异常上下文，日志请在边界层统一输出。
     */
    @Override // java.lang.Throwable
    public String getMessage() {
        String message = null;
        if (!Validator.isEmpty(this.code)) {
            message = MessageUtils.message(this.code, this.args);
        }
        if (message == null) {
            message = this.defaultMessage;
        }
        return message;
    }

    /** 获取模块标识。 */
    public String getModule() {
        return this.module;
    }

    /** 获取消息码。 */
    public String getCode() {
        return this.code;
    }

    /** 获取消息参数。 */
    public Object[] getArgs() {
        return this.args;
    }

    /** 获取默认错误信息。 */
    public String getDefaultMessage() {
        return this.defaultMessage;
    }
}
