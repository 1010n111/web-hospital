package com.hospital.server.base;

import java.io.Serializable;
import java.util.Objects;

public class HisAjaxResult<T> implements Serializable {
    private static final long serialVersionUID = 1;
    /** HIS 响应状态码。 */
    private int code;
    /** HIS 响应提示信息。 */
    private String msg;
    /** HIS 响应数据；可能包含患者或支付信息，不建议整体输出到日志。 */
    private T data;

    /**
     * 构造完整 HIS 响应。
     */
    public HisAjaxResult(final int code, final String msg, final T data) {
        this.code = code;
        this.msg = msg;
        this.data = data;
    }

    /**
     * 空构造，供序列化框架使用。
     */
    public HisAjaxResult() {
    }

    /**
     * 返回默认成功响应。
     */
    public static HisAjaxResult success() {
        return success("操作成功");
    }

    /**
     * 返回携带数据的成功响应。
     */
    public static HisAjaxResult success(Object data) {
        return success("操作成功", data);
    }

    /**
     * 返回指定提示和数据的成功响应。
     */
    public static HisAjaxResult success(String msg, Object data) {
        return new HisAjaxResult(0, msg, data);
    }

    /**
     * 返回默认失败响应。
     */
    public static HisAjaxResult error() {
        return error("操作失败");
    }

    /**
     * 返回指定提示的失败响应。
     */
    public static HisAjaxResult error(String msg) {
        return error(500, msg);
    }

    /**
     * 返回指定状态码和提示的失败响应。
     */
    public static HisAjaxResult error(int code, String msg) {
        return new HisAjaxResult(code, msg, null);
    }

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof HisAjaxResult)) {
            return false;
        }
        HisAjaxResult<?> other = (HisAjaxResult) o;
        if (!other.canEqual(this) || getCode() != other.getCode()) {
            return false;
        }
        Object this$msg = getMsg();
        Object other$msg = other.getMsg();
        if (this$msg == null) {
            if (other$msg != null) {
                return false;
            }
        } else if (!this$msg.equals(other$msg)) {
            return false;
        }
        Object this$data = getData();
        Object other$data = other.getData();
        return Objects.equals(this$data, other$data);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof HisAjaxResult;
    }

    public int hashCode() {
        int result = (59) + getCode();
        Object $msg = getMsg();
        int result2 = (result * 59) + ($msg == null ? 43 : $msg.hashCode());
        Object $data = getData();
        return (result2 * 59) + ($data == null ? 43 : $data.hashCode());
    }

    /**
     * 输出简要响应内容；注意 data 可能包含敏感业务数据，不要直接用于完整日志。
     */
    public String toString() {
        return "HisAjaxResult(code=" + getCode() + ", msg=" + getMsg() + ", data=" + getData() + ")";
    }

    public int getCode() {
        return this.code;
    }

    public void setCode(final int code) {
        this.code = code;
    }

    public String getMsg() {
        return this.msg;
    }

    public void setMsg(final String msg) {
        this.msg = msg;
    }

    public T getData() {
        return this.data;
    }

    public void setData(final T data) {
        this.data = data;
    }
}
