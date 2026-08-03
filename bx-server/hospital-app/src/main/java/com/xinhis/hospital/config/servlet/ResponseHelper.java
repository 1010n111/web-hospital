package com.xinhis.hospital.config.servlet;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.xinhis.hospital.core.ServiceException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.servlet.http.HttpServletResponse;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.io.Writer;
import java.nio.charset.StandardCharsets;
import java.util.Objects;

/**
 * 接口统一响应对象，封装成功状态、错误码、提示信息和业务数据。
 */
public class ResponseHelper<T> {
    private static final Logger log = LoggerFactory.getLogger(ResponseHelper.class);

    private boolean succeed;
    private Integer code;
    private String codeMsg;
    private T data;

    @JsonIgnore
    private ServiceException exception;
    private Object actionPayload;

    public ResponseHelper() {
        this.succeed = false;
    }

    private ResponseHelper(boolean succeed) {
        this.succeed = false;
        this.succeed = succeed;
    }

    public static <A> ResponseHelper<A> succeed() {
        return new ResponseHelper<>(true);
    }

    public static <A> ResponseHelper<A> failed() {
        return new ResponseHelper<>(false);
    }

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof ResponseHelper)) {
            return false;
        }
        ResponseHelper<?> other = (ResponseHelper) o;
        if (!other.canEqual(this) || isSucceed() != other.isSucceed()) {
            return false;
        }
        Object this$code = getCode();
        Object other$code = other.getCode();
        if (this$code == null) {
            if (other$code != null) {
                return false;
            }
        } else if (!this$code.equals(other$code)) {
            return false;
        }
        Object this$codeMsg = getCodeMsg();
        Object other$codeMsg = other.getCodeMsg();
        if (this$codeMsg == null) {
            if (other$codeMsg != null) {
                return false;
            }
        } else if (!this$codeMsg.equals(other$codeMsg)) {
            return false;
        }
        Object this$data = getData();
        Object other$data = other.getData();
        if (this$data == null) {
            if (other$data != null) {
                return false;
            }
        } else if (!this$data.equals(other$data)) {
            return false;
        }
        Object this$exception = getException();
        Object other$exception = other.getException();
        if (this$exception == null) {
            if (other$exception != null) {
                return false;
            }
        } else if (!this$exception.equals(other$exception)) {
            return false;
        }
        Object this$actionPayload = getActionPayload();
        Object other$actionPayload = other.getActionPayload();
        return Objects.equals(this$actionPayload, other$actionPayload);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof ResponseHelper;
    }

    public int hashCode() {
        int result = (59) + (isSucceed() ? 79 : 97);
        Object $code = getCode();
        int result2 = (result * 59) + ($code == null ? 43 : $code.hashCode());
        Object $codeMsg = getCodeMsg();
        int result3 = (result2 * 59) + ($codeMsg == null ? 43 : $codeMsg.hashCode());
        Object $data = getData();
        int result4 = (result3 * 59) + ($data == null ? 43 : $data.hashCode());
        Object $exception = getException();
        int result5 = (result4 * 59) + ($exception == null ? 43 : $exception.hashCode());
        Object $actionPayload = getActionPayload();
        return (result5 * 59) + ($actionPayload == null ? 43 : $actionPayload.hashCode());
    }

    public String toString() {
        return "ResponseHelper(succeed=" + isSucceed() + ", code=" + getCode() + ", codeMsg=" + getCodeMsg() + ", data=" + getData() + ", exception=" + getException() + ", actionPayload=" + getActionPayload() + ")";
    }

    public boolean isSucceed() {
        return this.succeed;
    }

    public void setSucceed(final boolean succeed) {
        this.succeed = succeed;
    }

    public Integer getCode() {
        return this.code;
    }

    public void setCode(final Integer code) {
        this.code = code;
    }

    public String getCodeMsg() {
        return this.codeMsg;
    }

    public void setCodeMsg(final String codeMsg) {
        this.codeMsg = codeMsg;
    }

    public T getData() {
        return this.data;
    }

    public void setData(final T data) {
        this.data = data;
    }

    public ServiceException getException() {
        return this.exception;
    }

    public void setException(final ServiceException exception) {
        this.exception = exception;
    }

    public Object getActionPayload() {
        return this.actionPayload;
    }

    public void setActionPayload(final Object actionPayload) {
        this.actionPayload = actionPayload;
    }

    public ResponseHelper<T> data(T data) {
        this.data = data;
        return this;
    }

    public ResponseHelper<T> actionPayload(Object actionPayload) {
        this.actionPayload = actionPayload;
        return this;
    }

    public ResponseHelper<T> exception(Throwable e) {
        if (e == null) {
            return this;
        }
        if (e instanceof ServiceException) {
            this.exception = (ServiceException) e;
        } else {
            this.exception = new ServiceException(e.getMessage(), e);
        }
        return this;
    }

    public ResponseHelper<T> codeAndMsg(Integer code, String codeMsg) {
        this.code = code;
        this.codeMsg = codeMsg;
        return this;
    }

    public ResponseHelper<T> changeSucceed(boolean succeed) {
        this.succeed = succeed;
        return this;
    }

    /**
     * 直接向 HttpServletResponse 写出当前响应对象，主要用于过滤器或拦截器场景。
     */
    public void write(HttpServletResponse response, String contentType) {
        response.setContentType(contentType);
        try {
            OutputStreamWriter osw = new OutputStreamWriter(response.getOutputStream(), StandardCharsets.UTF_8);
            Throwable th = null;
            PrintWriter writer = new PrintWriter((Writer) osw, true);
            Throwable th2 = null;
            try {
                ObjectMapper json = new ObjectMapper();
                String value = json.writeValueAsString(this);
                writer.write(value);
                if (writer != null) {
                    if (0 != 0) {
                        try {
                            writer.close();
                        } catch (Throwable th3) {
                            th2.addSuppressed(th3);
                        }
                    } else {
                        writer.close();
                    }
                }
                if (osw != null) {
                    if (0 != 0) {
                        try {
                            osw.close();
                        } catch (Throwable th4) {
                            th.addSuppressed(th4);
                        }
                    } else {
                        osw.close();
                    }
                }
            } catch (Throwable th5) {
                if (writer != null) {
                    if (0 != 0) {
                        try {
                            writer.close();
                        } catch (Throwable th6) {
                            th2.addSuppressed(th6);
                        }
                    } else {
                        writer.close();
                    }
                }
                throw th5;
            }
        } catch (Exception e) {
            log.error("响应内容写出失败", e);
        }
    }
}
