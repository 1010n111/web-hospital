package com.xinhis.hospital.utils;

import cn.hutool.core.img.ImgUtil;
import org.apache.commons.compress.compressors.CompressorStreamFactory;

/**
 * 常见 MIME 类型与扩展名映射工具。
 */
public class MimeTypeUtils {
    public static final String IMAGE_PNG = "image/png";
    public static final String IMAGE_JPG = "image/jpg";
    public static final String IMAGE_JPEG = "image/jpeg";
    public static final String IMAGE_BMP = "image/bmp";
    public static final String IMAGE_GIF = "image/gif";
    public static final String[] IMAGE_EXTENSION = {ImgUtil.IMAGE_TYPE_BMP, "gif", "jpg", "jpeg", "png"};
    public static final String[] FLASH_EXTENSION = {"swf", "flv"};
    public static final String[] MEDIA_EXTENSION = {"swf", "flv", "mp3", "wav", "wma", "wmv", "mid", "avi", "mpg", "asf", "rm", "rmvb"};
    public static final String[] VIDEO_EXTENSION = {"mp4", "avi", "rmvb"};
    public static final String[] DEFAULT_ALLOWED_EXTENSION = {ImgUtil.IMAGE_TYPE_BMP, "gif", "jpg", "jpeg", "png", "doc", "docx", "xls", "xlsx", "ppt", "pptx", "html", "htm", "txt", "rar", "zip", CompressorStreamFactory.GZIP, "bz2", "mp4", "avi", "rmvb", "pdf"};

    /** 按 MIME 类型返回常用扩展名。 */
    public static String getExtension(String prefix) {
        switch (prefix) {
            case "image/png":
                return "png";
            case "image/jpg":
                return "jpg";
            case "image/jpeg":
                return "jpeg";
            case "image/bmp":
                return ImgUtil.IMAGE_TYPE_BMP;
            case "image/gif":
                return "gif";
            default:
                return "";
        }
    }
}
