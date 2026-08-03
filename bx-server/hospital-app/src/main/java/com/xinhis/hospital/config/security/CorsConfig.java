package com.xinhis.hospital.config.security;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.CorsRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class CorsConfig implements WebMvcConfigurer {
    @Override
    public void addCorsMappings(CorsRegistry registry) {
        // 当前跨域配置保持关闭；如需放开跨域，必须先确认允许域名、凭证策略和安全边界。
//        registry.addMapping("/**")
//                .allowedOrigins("*") // 你的前端公网地址
//                .allowedMethods("GET", "POST", "PUT", "DELETE", "OPTIONS")
//                .allowedHeaders("*")
//                .allowCredentials(true)
//                .maxAge(3600);
    }
}
