package com.hospital.server.config.servlet;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.hospital.server.constant.Constants;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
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
 * 统一处理控制器响应体中的资源路径，将相对资源前缀替换为完整图片域名。
 */
@RestControllerAdvice(annotations = {RestController.class})
@Configuration
public class ResultControllerAdvice implements ResponseBodyAdvice<Object> {

    private static final Logger log = LoggerFactory.getLogger(ResultControllerAdvice.class);
    private static final Class[] annotations = {RequestMapping.class, GetMapping.class, PostMapping.class, DeleteMapping.class, PutMapping.class};
    @Value("${file.imageDomain}")
    private String imageDomain;
    @Autowired
    private ObjectMapper OBJECT_MAPPER;

    private String getReplaceImageUrl() {
        return this.imageDomain + Constants.RESOURCE_PREFIX;
    }

    @Override
    public boolean supports(MethodParameter returnType, Class converterType) {
        AnnotatedElement element = returnType.getAnnotatedElement();
        return Arrays.stream(annotations).anyMatch(anno -> {
            return anno.isAnnotation() && element.isAnnotationPresent(anno);
        });
    }

    @Override
    public Object beforeBodyWrite(Object body, MethodParameter returnType, MediaType selectedContentType, Class<? extends HttpMessageConverter<?>> selectedConverterType, ServerHttpRequest request, ServerHttpResponse response) {
        response.getHeaders().setContentType(selectedContentType);
        if ((body instanceof String) || body == null) {
            return body;
        }
        try {
            log.debug("开始统一转换响应资源路径, uri: {}", request.getURI());
            String jsonBody = this.OBJECT_MAPPER.writerWithDefaultPrettyPrinter().writeValueAsString(body);
            String reJsonBody = jsonBody.replace(Constants.RESOURCE_PREFIX, getReplaceImageUrl());
            return this.OBJECT_MAPPER.readValue(reJsonBody, body.getClass());
        } catch (JsonProcessingException e) {
            log.error("统一转换响应资源路径异常, uri: {}", request.getURI(), e);
            return null;
        }
    }
}
