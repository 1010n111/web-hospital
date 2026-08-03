package com.hospital.server.config.servlet;

import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.After;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;
import org.aspectj.lang.annotation.Pointcut;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpMethod;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import javax.servlet.http.HttpServletRequest;

/**
 * 控制器访问日志切面，记录请求入口的基础信息，方便排查接口调用问题。
 */
@Aspect
@Component
public class WebLogAspect {
    private static final Logger log = LoggerFactory.getLogger(WebLogAspect.class);

    @Pointcut("execution(* com.hospital.server.controller.*.*(..))")
    public void webLog() {
    }

    /**
     * 请求进入控制器前记录 URL、HTTP 方法、处理方法和客户端 IP。
     */
    @Before("webLog()")
    public void doBefore(JoinPoint joinPoint) throws Throwable {
        log.info("========================================== Start ==========================================");
        ServletRequestAttributes attributes = (ServletRequestAttributes) RequestContextHolder.getRequestAttributes();
        HttpServletRequest request = attributes.getRequest();
        log.info("URL            : {}", request.getRequestURL().toString());
        log.info("HTTP Method    : {}", request.getMethod());
        log.info("Class Method   : {}.{}", joinPoint.getSignature().getDeclaringTypeName(), joinPoint.getSignature().getName());
        log.info("IP             : {}", request.getRemoteAddr());
        if (HttpMethod.GET.toString().equalsIgnoreCase(request.getMethod())) {
            log.info("Request Args   : {}", request.getQueryString());
        }
    }

    @After("webLog()")
    public void doAfter() throws Throwable {
        log.info("=========================================== End ===========================================");
        log.info("");
    }
}
