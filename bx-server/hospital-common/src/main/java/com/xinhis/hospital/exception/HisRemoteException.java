package com.xinhis.hospital.exception;

/**
 * HIS 远程调用异常，仅携带错误上下文。
 * 日志应在 controller/service 边界统一处理，避免在构造器或 getter 中泄露用户或 HIS 数据。
 */
public class HisRemoteException extends RuntimeException {
    private static final long serialVersionUID = 1;
    /** 异常码。 */
    private Integer code;
    /** 错误信息。 */
    private final String message;

    /** 创建 HIS 远程异常，仅保存错误信息。 */
    public HisRemoteException(String message) {
        this.message = message;
    }

    /** 创建 HIS 远程异常，仅保存错误信息和异常码。 */
    public HisRemoteException(String message, Integer code) {
        this.message = message;
        this.code = code;
    }

    /** 创建 HIS 远程异常，仅保存错误信息和根因异常。 */
    public HisRemoteException(String message, Throwable e) {
        super(message, e);
        this.message = message;
    }

    /** 返回错误信息。 */
    @Override // java.lang.Throwable
    public String getMessage() {
        return this.message;
    }

    /** 获取异常码。 */
    public Integer getCode() {
        return this.code;
    }
}
