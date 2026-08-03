package com.hospital.server.config;

import lombok.RequiredArgsConstructor;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.hospital.server.constant.Constants;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.MethodParameter;
import org.springframework.http.MediaType;
import org.springframework.http.converter.HttpMessageConverter;
import org.springframework.http.server.ServerHttpRequest;
import org.springframework.http.server.ServerHttpResponse;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.method.annotation.ResponseBodyAdvice;

import java.lang.reflect.AnnotatedElement;
import java.util.Arrays;

/**
 * 统一处理后台接口响应体的全局增强器。
 *
 * <p>当前主要用于拦截带有 Spring MVC 映射注解的 {@link RestController} 方法，
 * 后续如需统一替换资源地址或包装返回值，可在 {@link #beforeBodyWrite} 中扩展。</p>
 */
@RestControllerAdvice(annotations = {RestController.class})
@Configuration
@RequiredArgsConstructor
public class ResultControllerAdvice implements ResponseBodyAdvice<Object> {

    private static final Logger log = LoggerFactory.getLogger(ResultControllerAdvice.class);
    private static final Class[] annotations = {RequestMapping.class, GetMapping.class, PostMapping.class, DeleteMapping.class, PutMapping.class};
    @Value("${file.imageDomain}")
    private String imageDomain;
    private final ObjectMapper OBJECT_MAPPER;

    /**
     * 获取静态资源访问前缀，用于将本地资源路径转换为完整图片访问地址。
     */
    private String getReplaceImageUrl() {
        return this.imageDomain + Constants.RESOURCE_PREFIX;
    }

    /**
     * 仅对声明了常用请求映射注解的接口方法启用响应体增强。
     */
    @Override // org.springframework.web.servlet.mvc.method.annotation.ResponseBodyAdvice
    public boolean supports(MethodParameter returnType, Class converterType) {
        AnnotatedElement element = returnType.getAnnotatedElement();
        return Arrays.stream(annotations).anyMatch(anno -> {
            return anno.isAnnotation() && element.isAnnotationPresent(anno);
        });
    }

    /**
     * 在响应写出前统一处理返回体；字符串和空响应保持原样，避免消息转换异常。
     */
    @Override // org.springframework.web.servlet.mvc.method.annotation.ResponseBodyAdvice
    public Object beforeBodyWrite(Object body, MethodParameter returnType, MediaType selectedContentType, Class<? extends HttpMessageConverter<?>> selectedConverterType, ServerHttpRequest request, ServerHttpResponse response) {
        response.getHeaders().setContentType(selectedContentType);
        if ((body instanceof String) || body == null) {
            return body;
        }
        return body;
    }
}
