package com.hospital.server.core;

/**
 * 应用通用业务异常，支持业务状态码和前端动作载荷。
 */
public class ServiceException extends RuntimeException {
    private Throwable e;
    private Object payload;
    private Integer code;

    /**
     * 创建带原始异常的业务异常。
     */
    public ServiceException(String message, Throwable e) {
        super(message);
        this.e = e;
    }

    /**
     * 创建仅包含业务提示的异常。
     */
    public ServiceException(String message) {
        super(message);
    }

    /**
     * 创建业务异常实例。
     */
    public static ServiceException newInstance(String message, Throwable e) {
        return new ServiceException(message, e);
    }

    /**
     * 设置业务状态码，支持链式调用。
     */
    public ServiceException code(Integer code) {
        this.code = code;
        return this;
    }

    public Integer getCode() {
        return this.code;
    }

    public void setCode(Integer code) {
        this.code = code;
    }

    public Object getPayload() {
        return this.payload;
    }

    public void setPayload(Object payload) {
        this.payload = payload;
    }

    /**
     * 获取异常堆栈文本，用于统一异常返回或记录。
     */
    public String getExceptionStackTrace(Throwable e) {
        if (e == null) {
            return String.format("Error: %s", getMessage());
        }
        return ServiceExceptionHelper.exceptionStackTrace(e);
    }
}
