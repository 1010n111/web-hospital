package com.hospital.server.config.servlet;

import com.hospital.server.core.ParamsInvalidException;
import com.hospital.server.core.ServiceException;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import java.util.Optional;

@RestControllerAdvice
public class ExceptionHandle {
    private static final Logger logger = LogManager.getLogger(ExceptionHandle.class);

    /**
     * 统一处理控制层抛出的业务异常和未知异常，保证接口返回结构一致。
     */
    @ExceptionHandler({Exception.class})
    @ResponseBody
    public Object handle(Exception exception) {
        if (exception instanceof ParamsInvalidException) {
            logger.warn("请求参数校验失败: {}", exception.getMessage());
            return ResponseHelper.failed().codeAndMsg(100000, exception.getMessage());
        }
        if (exception instanceof ServiceException) {
            ServiceException e = (ServiceException) exception;
            Integer code = Optional.ofNullable(e.getCode()).orElse(500);
            logger.warn("业务处理异常, code: {}, message: {}", code, e.getMessage());
            return ResponseHelper.failed().codeAndMsg(code, e.getMessage()).actionPayload(e.getPayload());
        }
        logger.error("抱歉系统出现未知错误!", exception);
        return ResponseHelper.failed().codeAndMsg(500, "抱歉系统出现未知错误, 请与管理员或者客服联系.");
    }
}
