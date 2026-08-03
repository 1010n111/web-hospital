package com.xinhis.hospital.config;

import com.xinhis.hospital.interceptor.ImageTokenValidationInterceptor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * 图片访问令牌校验配置，为图片资源路径注册鉴权拦截器。
 */
@Configuration
public class ImageTokenValidationConfig implements WebMvcConfigurer {
    private static final Logger log = LoggerFactory.getLogger(ImageTokenValidationConfig.class);

    @Autowired
    private ImageTokenValidationInterceptor imageTokenValidationInterceptor;

    /**
     * 仅拦截 /image/** 路径，避免影响普通接口和静态资源访问。
     */
    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(this.imageTokenValidationInterceptor).addPathPatterns("/image/**");
        log.info("图片令牌校验拦截器已注册, pathPattern: /image/**");
    }
}
