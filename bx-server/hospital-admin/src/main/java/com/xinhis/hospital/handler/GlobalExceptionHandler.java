package com.xinhis.hospital.handler;

import cn.hutool.core.lang.Validator;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.exception.CustomException;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.authentication.AccountExpiredException;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.http.converter.HttpMessageNotReadableException;
import org.springframework.web.HttpMediaTypeNotSupportedException;
import org.springframework.validation.BindException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.servlet.NoHandlerFoundException;

/**
 * 后台全局异常处理器。
 *
 * <p>统一拦截业务异常、权限异常、参数异常和系统异常，并转换为标准响应。</p>
 */
@RestControllerAdvice
public class GlobalExceptionHandler {
    private static final Logger log = LoggerFactory.getLogger(GlobalExceptionHandler.class);

    /**
     * 处理业务异常，优先使用异常中携带的业务错误码。
     */
    @ExceptionHandler({CustomException.class})
    public AjaxResult businessException(CustomException e) {
        log.warn("后台业务异常，错误码：{}，原因：{}", e.getCode(), e.getMessage());
        if (Validator.isNull(e.getCode())) {
            return AjaxResult.error(e.getMessage());
        }
        return AjaxResult.error(e.getCode().intValue(), e.getMessage());
    }

    /**
     * 处理接口路径不存在异常。
     */
    @ExceptionHandler({NoHandlerFoundException.class})
    public AjaxResult handlerNoFoundException(Exception e) {
        log.error("后台接口路径不存在：{}", e.getMessage(), e);
        return AjaxResult.error(404, "路径不存在，请检查路径是否正确");
    }

    /**
     * 处理权限不足异常。
     */
    @ExceptionHandler({AccessDeniedException.class})
    public AjaxResult handleAuthorizationException(AccessDeniedException e) {
        log.warn("后台访问权限不足：{}", e.getMessage());
        return AjaxResult.error(403, "没有权限，请联系管理员授权");
    }

    /**
     * 处理账号过期异常。
     */
    @ExceptionHandler({AccountExpiredException.class})
    public AjaxResult handleAccountExpiredException(AccountExpiredException e) {
        log.warn("后台账号已过期：{}", e.getMessage(), e);
        return AjaxResult.error(e.getMessage());
    }

    /**
     * 处理用户不存在异常。
     */
    @ExceptionHandler({UsernameNotFoundException.class})
    public AjaxResult handleUsernameNotFoundException(UsernameNotFoundException e) {
        log.warn("后台用户不存在：{}", e.getMessage(), e);
        return AjaxResult.error(e.getMessage());
    }

    /**
     * 处理未被其他处理器捕获的系统异常。
     */
    @ExceptionHandler({Exception.class})
    public AjaxResult handleException(Exception e) {
        log.error("后台系统异常：{}", e.getMessage(), e);
        return AjaxResult.error("服务器异常,请联系技术人员排查");
    }

    /**
     * 处理参数绑定校验异常。
     */
    @ExceptionHandler({BindException.class})
    public AjaxResult validatedBindException(BindException e) {
        log.warn("后台参数校验失败：{}", e.getMessage(), e);
        String message = e.getAllErrors().get(0).getDefaultMessage();
        return AjaxResult.error(message);
    }
    
    /**
     * 处理请求体 JSON 格式或字段类型错误。
     */
    @ExceptionHandler({HttpMessageNotReadableException.class})
    public AjaxResult handleHttpMessageNotReadableException(HttpMessageNotReadableException e) {
        log.warn("后台请求体参数解析失败：{}", e.getMessage(), e);
        return AjaxResult.error("请求参数格式错误，请检查字段类型是否正确");
    }
    
    /**
     * 处理请求 Content-Type 不支持异常。
     */
    @ExceptionHandler({HttpMediaTypeNotSupportedException.class})
    public AjaxResult handleHttpMediaTypeNotSupportedException(HttpMediaTypeNotSupportedException e) {
        log.warn("后台请求Content-Type不支持：{}", e.getMessage(), e);
        return AjaxResult.error("请求Content-Type不支持，请使用application/json");
    }

    /**
     * 处理非法参数异常。
     */
    @ExceptionHandler({IllegalArgumentException.class})
    public AjaxResult handleIllegalArgumentException(IllegalArgumentException e) {
        log.warn("后台非法参数异常：{}", e.getMessage());
        return AjaxResult.error(500, e.getMessage());
    }
}
