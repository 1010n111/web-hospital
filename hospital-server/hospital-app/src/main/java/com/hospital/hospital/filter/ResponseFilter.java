package com.hospital.server.filter;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import javax.servlet.*;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.nio.charset.StandardCharsets;

/**
 * 响应内容过滤器，用于处理并输出最终响应体。
 */
public class ResponseFilter implements Filter {

    private static final Logger log = LoggerFactory.getLogger(ResponseFilter.class);

    /**
     * 先缓存响应内容，再交给路由器统一处理后输出。
     */
    @Override // javax.servlet.Filter
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain filterChain) throws ServletException, IOException {
        ResponseWrapper wrapperResponse = new ResponseWrapper((HttpServletResponse) response);
        filterChain.doFilter(request, wrapperResponse);
        byte[] content = wrapperResponse.getContent();
        if (content.length > 0) {
            String str = new String(content, StandardCharsets.UTF_8);
            try {
                str = new ResponseRouter().filter(str);
            } catch (Exception e) {
                log.error("响应内容处理失败，已保留原始输出，异常类型：{}，消息：{}", e.getClass().getSimpleName(), e.getMessage(), e);
            }
            ServletOutputStream outputStream = response.getOutputStream();
            if (str.length() > 0) {
                outputStream.write(str.getBytes());
                outputStream.flush();
                outputStream.close();
                response.flushBuffer();
            }
        }
    }
}
