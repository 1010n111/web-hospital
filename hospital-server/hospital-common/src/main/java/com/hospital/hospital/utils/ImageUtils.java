package com.hospital.server.utils;

import cn.hutool.core.util.StrUtil;
import com.hospital.server.config.FileConfig;
import com.hospital.server.constant.Constants;
import org.apache.poi.util.IOUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.ByteArrayInputStream;
import java.io.FileInputStream;
import java.io.InputStream;
import java.net.URL;
import java.net.URLConnection;
import java.util.Arrays;

/**
 * 图片读取工具。
 * 注意：日志中避免输出完整路径、文件名等敏感标识。
 */
public class ImageUtils {
    private static final Logger log = LoggerFactory.getLogger(ImageUtils.class);

    /**
     * 按路径读取图片字节数组。
     */
    public static byte[] getImage(String imagePath) {
        InputStream is = getFile(imagePath);
        try {
            try {
                byte[] byteArray = IOUtils.toByteArray(is);
                IOUtils.closeQuietly(is);
                return byteArray;
            } catch (Exception e) {
                log.error("图片加载异常 {}", e);
                IOUtils.closeQuietly(is);
                return null;
            }
        } catch (Throwable th) {
            IOUtils.closeQuietly(is);
            throw th;
        }
    }

    /**
     * 按路径获取图片输入流。
     */
    public static InputStream getFile(String imagePath) {
        try {
            byte[] result = readFile(imagePath);
            return new ByteArrayInputStream(Arrays.copyOf(result, result.length));
        } catch (Exception e) {
            log.error("获取图片异常 {}", e);
            return null;
        }
    }

    /**
     * 读取本地或远程图片文件字节。
     */
    public static byte[] readFile(String url) {
        InputStream in;
        try {
            try {
                if (url.startsWith("http")) {
                    URL urlObj = new URL(url);
                    URLConnection urlConnection = urlObj.openConnection();
                    urlConnection.setConnectTimeout(30000);
                    urlConnection.setReadTimeout(60000);
                    urlConnection.setDoInput(true);
                    in = urlConnection.getInputStream();
                } else {
                    String localPath = FileConfig.getUploadPath();
                    String downloadPath = localPath + StrUtil.subAfter(url, Constants.RESOURCE_PREFIX, false);
                    in = new FileInputStream(downloadPath);
                }
                byte[] byteArray = IOUtils.toByteArray(in);
                IOUtils.closeQuietly(null);
                return byteArray;
            } catch (Exception e) {
                log.error("获取文件路径异常 {}", e);
                IOUtils.closeQuietly(null);
                return null;
            }
        } catch (Throwable th) {
            IOUtils.closeQuietly(null);
            throw th;
        }
    }
}
