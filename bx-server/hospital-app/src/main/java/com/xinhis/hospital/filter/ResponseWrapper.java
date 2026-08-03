package com.xinhis.hospital.filter;

import javax.servlet.ServletOutputStream;
import javax.servlet.WriteListener;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpServletResponseWrapper;
import java.io.ByteArrayOutputStream;
import java.io.IOException;

/**
 * 响应包装器，用于缓存输出内容以便后续处理。
 */
public class ResponseWrapper extends HttpServletResponseWrapper {
    private final ByteArrayOutputStream buffer;
    private final ServletOutputStream out;

    /**
     * 创建响应包装器并初始化缓存流。
     *
     * @param httpServletResponse 原始响应对象
     */
    public ResponseWrapper(HttpServletResponse httpServletResponse) {
        super(httpServletResponse);
        this.buffer = new ByteArrayOutputStream();
        this.out = new WrapperOutputStream(this.buffer);
    }

    /**
     * 获取缓存输出流。
     */
    @Override // javax.servlet.ServletResponseWrapper, javax.servlet.ServletResponse
    public ServletOutputStream getOutputStream() {
        return this.out;
    }

    /**
     * 刷新缓存输出流。
     */
    @Override // javax.servlet.ServletResponseWrapper, javax.servlet.ServletResponse
    public void flushBuffer() throws IOException {
        if (this.out != null) {
            this.out.flush();
        }
    }

    /**
     * 获取缓存的响应内容。
     *
     * @return 响应字节数组
     */
    public byte[] getContent() throws IOException {
        flushBuffer();
        return this.buffer.toByteArray();
    }

    /**
     * 将响应内容写入字节缓存。
     */
    static class WrapperOutputStream extends ServletOutputStream {
        private final ByteArrayOutputStream bos;

        /**
         * 创建输出流包装器。
         *
         * @param bos 字节缓存流
         */
        public WrapperOutputStream(ByteArrayOutputStream bos) {
            this.bos = bos;
        }

        /**
         * 写入单个字节到缓存。
         *
         * @param b 字节值
         */
        @Override // java.io.OutputStream
        public void write(int b) {
            this.bos.write(b);
        }

        /**
         * 当前输出流始终可写。
         *
         * @return 是否就绪
         */
        @Override // javax.servlet.ServletOutputStream
        public boolean isReady() {
            return false;
        }

        /**
         * 预留的异步写监听设置入口。
         *
         * @param arg0 写监听器
         */
        @Override // javax.servlet.ServletOutputStream
        public void setWriteListener(WriteListener arg0) {
        }
    }
}
