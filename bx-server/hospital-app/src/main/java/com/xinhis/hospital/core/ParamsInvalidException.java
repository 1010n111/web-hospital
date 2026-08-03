package com.xinhis.hospital.core;

/**
 * 参数校验失败时抛出的业务异常。
 */
public class ParamsInvalidException extends ServiceException {
    /**
     * 创建参数无效异常。
     */
    public ParamsInvalidException(String message, Throwable e) {
        super(message, e);
    }
}
