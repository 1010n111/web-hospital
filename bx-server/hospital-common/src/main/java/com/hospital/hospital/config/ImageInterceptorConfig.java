package com.hospital.server.config;

import com.hospital.server.interceptor.ImageAntiTheftInterceptor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * 图片防盗链拦截器注册配置。
 *
 * <p>仅负责把 <code>/image/**</code> 交给防盗链拦截器处理，随后再由
 * {@link ResourcesConfig} 映射到本地上传目录。这里不改变拦截顺序和匹配规则。</p>
 */
@Configuration
public class ImageInterceptorConfig implements WebMvcConfigurer {

    @Autowired
    private ImageAntiTheftInterceptor imageAntiTheftInterceptor;

    @Override // org.springframework.web.servlet.config.annotation.WebMvcConfigurer
    public void addInterceptors(InterceptorRegistry registry) {
        // /image/** 先进入防盗链拦截器，再由 ResourcesConfig 映射到本地上传目录。
        registry.addInterceptor(this.imageAntiTheftInterceptor).addPathPatterns("/image/**");
    }
}
