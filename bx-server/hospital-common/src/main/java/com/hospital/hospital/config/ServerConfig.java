package com.hospital.server.config;

import com.hospital.server.utils.ServletUtils;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import javax.servlet.http.HttpServletRequest;
import java.util.Objects;

/**
 * 服务域名与当前请求地址工具。
 *
 * <p>用于根据当前请求拼接访问地址，适合图片、附件等资源回传。
 * 仅返回域名/上下文路径，不输出请求头、请求体或其他敏感字段。</p>
 */
@Component
public class ServerConfig {

    @Value("${file.imageDomain}")
    private String imageDomain;

    public static String getDomain(HttpServletRequest request) {
        StringBuffer url = request.getRequestURL();
        String contextPath = request.getServletContext().getContextPath();
        return url.delete(url.length() - request.getRequestURI().length(), url.length()).append(contextPath).toString();
    }

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof ServerConfig)) {
            return false;
        }
        ServerConfig other = (ServerConfig) o;
        if (!other.canEqual(this)) {
            return false;
        }
        Object this$imageDomain = getImageDomain();
        Object other$imageDomain = other.getImageDomain();
        return Objects.equals(this$imageDomain, other$imageDomain);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof ServerConfig;
    }

    public int hashCode() {
        Object $imageDomain = getImageDomain();
        int result = (59) + ($imageDomain == null ? 43 : $imageDomain.hashCode());
        return result;
    }

    public String toString() {
        return "ServerConfig(imageDomain=" + getImageDomain() + ")";
    }

    public String getImageDomain() {
        return this.imageDomain;
    }

    public void setImageDomain(final String imageDomain) {
        this.imageDomain = imageDomain;
    }

    public String getUrl() {
        HttpServletRequest request = ServletUtils.getRequest();
        return getDomain(request);
    }
}
