package com.xinhis.hospital.config;

import com.xinhis.hospital.interceptor.RepeatSubmitInterceptor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.servlet.config.annotation.CorsRegistry;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

/**
 * 静态资源、重复提交与 CORS 统一配置。
 *
 * <p>这里只做 MVC 级别的注册，不改变资源路径、拦截器顺序或跨域策略。
 * 上传路径和域名来自 {@link FileConfig}，因此不应在启动日志中打印这些值。</p>
 */
@Configuration
public class ResourcesConfig implements WebMvcConfigurer {

    @Autowired
    private RepeatSubmitInterceptor repeatSubmitInterceptor;

    @Override // org.springframework.web.servlet.config.annotation.WebMvcConfigurer
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // 上传文件统一通过 /image/** 暴露，实际文件根目录来自 file.uploadPath。
        registry.addResourceHandler("/image/**").addResourceLocations("file:" + FileConfig.getUploadPath() + "/");
    }

    @Override // org.springframework.web.servlet.config.annotation.WebMvcConfigurer
    public void addInterceptors(InterceptorRegistry registry) {
        // 重复提交拦截器内部只对带 @RepeatSubmit 的接口生效。
        registry.addInterceptor(this.repeatSubmitInterceptor).addPathPatterns("/**");
    }

    @Override // org.springframework.web.servlet.config.annotation.WebMvcConfigurer
    public void addCorsMappings(CorsRegistry registry) {
        // 当前前端/小程序多端访问依赖全局 CORS 放行，收敛策略需同步客户端域名配置。
        registry.addMapping("/**").allowedHeaders("*").allowedMethods("*").maxAge(CrossOrigin.DEFAULT_MAX_AGE).allowedOrigins("*");
    }
}
