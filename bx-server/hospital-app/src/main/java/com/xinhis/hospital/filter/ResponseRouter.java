package com.xinhis.hospital.filter;

/**
 * 响应内容路由器，负责按业务规则处理响应文本。
 */
public class ResponseRouter {
    /**
     * 预留的统一处理入口。
     */
    public static String un() {
        return "";
    }

    /**
     * 对响应内容进行业务级处理。
     *
     * @param data 原始响应内容
     * @return 处理后的响应内容
     */
    public String filter(String data) {
        return data;
    }
}
