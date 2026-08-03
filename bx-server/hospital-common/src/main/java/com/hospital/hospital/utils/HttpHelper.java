package com.hospital.server.utils;

import cn.hutool.core.exceptions.ExceptionUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.servlet.ServletRequest;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;

/**
 * HTTP 请求体读取工具。
 * 注意：不记录请求体、请求头、Cookie、查询参数等敏感信息。
 */
public class HttpHelper {
    private static final Logger LOGGER = LoggerFactory.getLogger(HttpHelper.class);

    /**
     * 读取请求体字符串。
     */
    public static String getBodyString(ServletRequest request) {
        StringBuilder sb = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(request.getInputStream(), StandardCharsets.UTF_8))) {
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line);
            }
        } catch (IOException e) {
            LOGGER.warn("读取请求体失败，requestClass={}", request.getClass().getName());
            LOGGER.error("读取请求体异常：{}", ExceptionUtil.getMessage(e), e);
        }
        return sb.toString();
    }
}
