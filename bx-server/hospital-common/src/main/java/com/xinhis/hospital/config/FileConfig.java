package com.xinhis.hospital.config;

import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

/**
 * 文件上传相关配置。
 *
 * <p>运行时只负责承载上传根目录和文件访问域名，供静态资源映射、
 * 上传工具类和图片访问地址拼接统一使用。</p>
 *
 * <p>注意：上传路径、文件域名、证书路径、Redis 连接信息等环境值均
 * 不应写入日志，避免泄露部署细节。</p>
 */
@ConfigurationProperties(prefix = "file")
@Component
public class FileConfig {
    public static final String PDF = "/pdf";
    public static final String ARTICLE = "/article";
    public static final String PICS = "/pics";

    /** Spring 注入静态上传根目录，供工具类和静态资源映射统一使用。 */
    private static String uploadPath;

    /** 文件访问域名由环境配置控制，避免在代码中硬编码公网地址。 */
    private static String fileDomain;

    public static String getUploadPath() {
        return uploadPath;
    }

    public void setUploadPath(String uploadPath2) {
        uploadPath = uploadPath2;
    }

    public static String getFileDomain() {
        return fileDomain;
    }

    public void setFileDomain(String fileDomain2) {
        fileDomain = fileDomain2;
    }

    public static String getPicsPath() {
        return getUploadPath() + PICS;
    }

    public static String getUploadFileDomain() {
        return getFileDomain();
    }

    public static String getPdfPath() {
        return getUploadPath() + PDF;
    }

    public static String getArticlePath() {
        return getUploadPath() + ARTICLE;
    }

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof FileConfig)) {
            return false;
        }
        FileConfig other = (FileConfig) o;
        return other.canEqual(this);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof FileConfig;
    }

    public int hashCode() {
        return 1;
    }

    public String toString() {
        return "FileConfig()";
    }
}
