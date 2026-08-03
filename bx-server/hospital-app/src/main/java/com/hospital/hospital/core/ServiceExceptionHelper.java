package com.hospital.server.core;

import java.io.ByteArrayOutputStream;
import java.io.PrintStream;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * 业务异常辅助工具，封装前端提示载荷和异常堆栈转换。
 */
public class ServiceExceptionHelper {
    private static final Logger log = LoggerFactory.getLogger(ServiceExceptionHelper.class);

    public static final String ACTION_TYPE_ALERT_INFO = "alert_info";
    public static final String ACTION_TYPE_ALERT_WARNING = "alert_warning";
    public static final String ACTION_TYPE_ALERT_SUCCESS = "alert_success";
    public static final String ACTION_TYPE_ALERT_ERROR = "alert_error";
    static final String ACTION_TYPE = "actionType";
    static final String ACTION_TYPE_ALERT_MSG = "alertMsg";

    /**
     * 构建前端动作提示载荷。
     */
    public static Map<String, Object> buildActionPayload(String actionType, String message) {
        Map<String, Object> payload = new HashMap<>();
        payload.put(ACTION_TYPE, actionType);
        payload.put(ACTION_TYPE_ALERT_MSG, message);
        return payload;
    }

    /**
     * 创建带前端错误弹窗提示的业务异常。
     */
    public static ServiceException serviceExceptionWithUIAlertError(String message, Throwable e) {
        log.warn("创建前端错误提示业务异常，message={}", message);
        ServiceException serviceException = ServiceException.newInstance(message, e);
        serviceException.setPayload(buildActionPayload(ACTION_TYPE_ALERT_ERROR, message));
        return serviceException;
    }

    /* JADX WARN: Not initialized variable reg: 7, insn: 0x00c6: MOVE (r0 I:??[int, float, boolean, short, byte, char, OBJECT, ARRAY]) = (r7 I:??[int, float, boolean, short, byte, char, OBJECT, ARRAY] A[D('out' java.io.ByteArrayOutputStream)]) A[TRY_LEAVE], block:B:43:0x00c6 */
    /* JADX WARN: Not initialized variable reg: 8, insn: 0x00ca: MOVE (r0 I:??[int, float, boolean, short, byte, char, OBJECT, ARRAY]) = (r8 I:??[int, float, boolean, short, byte, char, OBJECT, ARRAY]), block:B:45:0x00ca */
    /**
     * 将异常堆栈转换为字符串，便于统一输出。
     */
    public static String exceptionStackTrace(Throwable e) {
        if (Objects.isNull(e)) {
            log.debug("异常堆栈转换跳过：异常对象为空");
            return "";
        }
        StringBuilder stringBuilder = new StringBuilder();
        try {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            Throwable th = null;
            PrintStream writer = new PrintStream(out);
            Throwable th2 = null;
            try {
                try {
                    e.printStackTrace(writer);
                    writer.flush();
                    stringBuilder.append(new String(out.toByteArray()));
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
                    if (out != null) {
                        if (0 != 0) {
                            try {
                                out.close();
                            } catch (Throwable th4) {
                                th.addSuppressed(th4);
                            }
                        } else {
                            out.close();
                        }
                    }
                } catch (Throwable th5) {
                    if (writer != null) {
                        if (th2 != null) {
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
            } finally {
            }
        } catch (Exception e1) {
            log.warn("异常堆栈转换失败", e1);
        }
        return stringBuilder.toString();
    }
}
