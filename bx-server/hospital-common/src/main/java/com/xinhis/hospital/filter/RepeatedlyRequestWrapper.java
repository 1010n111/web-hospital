package com.xinhis.hospital.filter;

import com.xinhis.hospital.utils.HttpHelper;

import javax.servlet.ReadListener;
import javax.servlet.ServletInputStream;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletRequestWrapper;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;

/**
 * 可重复读取请求体的包装器。
 *
 * <p>构造时会一次性读取原始请求体并缓存为字节数组，后续多次调用
 * {@link #getReader()} 或 {@link #getInputStream()} 都可读取同一份内容。
 * 这对重复提交判断很有用，但也意味着缓存字节可能包含敏感业务数据，
 * 因此不要将 body、query string、headers、cookies、tokens、openid、患者 ID、
 * 支付 ID、HIS 标识、上传路径、Redis 细节或证书路径写入日志。</p>
 */
public class RepeatedlyRequestWrapper extends HttpServletRequestWrapper {
    private final byte[] body;

    /**
     * 读取原始请求体并缓存，保证后续可以重复消费。
     */
    public RepeatedlyRequestWrapper(HttpServletRequest request, ServletResponse response) throws IOException {
        super(request);
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        this.body = HttpHelper.getBodyString(request).getBytes(StandardCharsets.UTF_8);
    }

    @Override // javax.servlet.ServletRequestWrapper, javax.servlet.ServletRequest
    public BufferedReader getReader() throws IOException {
        return new BufferedReader(new InputStreamReader(getInputStream()));
    }

    @Override // javax.servlet.ServletRequestWrapper, javax.servlet.ServletRequest
    public ServletInputStream getInputStream() throws IOException {
        final ByteArrayInputStream bais = new ByteArrayInputStream(this.body);
        return new ServletInputStream() { // from class: com.xinhis.hospital.filter.RepeatedlyRequestWrapper.1
            @Override // java.io.InputStream
            public int read() throws IOException {
                return bais.read();
            }

            @Override // java.io.InputStream
            public int available() throws IOException {
                return RepeatedlyRequestWrapper.this.body.length;
            }

            @Override // javax.servlet.ServletInputStream
            public boolean isFinished() {
                return false;
            }

            @Override // javax.servlet.ServletInputStream
            public boolean isReady() {
                return false;
            }

            @Override // javax.servlet.ServletInputStream
            public void setReadListener(ReadListener readListener) {
            }
        };
    }
}
