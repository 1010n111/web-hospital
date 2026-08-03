package com.xinhis.hospital.interceptor;

import com.alibaba.fastjson.JSONObject;
import com.xinhis.hospital.annotation.RepeatSubmit;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.utils.ServletUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.method.HandlerMethod;
import org.springframework.web.servlet.handler.HandlerInterceptorAdapter;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.lang.reflect.Method;

/**
 * 重复提交拦截器基类。
 *
 * <p>子类负责实现重复提交判断逻辑；此处仅在命中 {@link RepeatSubmit}
 * 且判定为重复时返回统一错误。日志只保留 method 和 uri 等最小元数据，
 * 不要输出请求体、查询串、Header、Cookie、Token、openid、患者/订单/支付/HIS
 * 标识，也不要把上传路径、Redis 细节或证书路径写入日志。</p>
 */
@Component
public abstract class RepeatSubmitInterceptor extends HandlerInterceptorAdapter {
    private static final Logger log = LoggerFactory.getLogger(RepeatSubmitInterceptor.class);

    public abstract boolean isRepeatSubmit(HttpServletRequest request);

    @Override // org.springframework.web.servlet.HandlerInterceptor
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        if (handler instanceof HandlerMethod) {
            HandlerMethod handlerMethod = (HandlerMethod) handler;
            Method method = handlerMethod.getMethod();
            RepeatSubmit annotation = method.getAnnotation(RepeatSubmit.class);
            if (annotation != null && isRepeatSubmit(request)) {
                log.warn("重复提交被拦截，method={}，uri={}", request.getMethod(), request.getRequestURI());
                AjaxResult ajaxResult = AjaxResult.error("不允许重复提交，请稍后再试");
                ServletUtils.renderString(response, JSONObject.toJSONString(ajaxResult));
                return false;
            }
            return true;
        }
        return super.preHandle(request, response, handler);
    }
}
