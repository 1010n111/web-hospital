package com.hospital.server.utils;

import cn.hutool.core.lang.Validator;
import cn.hutool.http.HtmlUtil;
import com.google.common.net.HttpHeaders;
import org.bouncycastle.asn1.cmc.BodyPartID;

import javax.servlet.http.HttpServletRequest;
import java.net.InetAddress;
import java.net.UnknownHostException;

/**
 * IP 获取与内网判断工具，结果仅用于控制逻辑，不应记录完整身份上下文。
 */
public class IpUtils {
    /**
     * 从常见代理头中提取客户端 IP。
     */
    public static String getIpAddr(HttpServletRequest request) {
        if (request == null) {
            return "unknown";
        }
        String ip = request.getHeader("x-forwarded-for");
        if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("Proxy-Client-IP");
        }
        if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader(HttpHeaders.X_FORWARDED_FOR);
        }
        if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("WL-Proxy-Client-IP");
        }
        if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getHeader("X-Real-IP");
        }
        if (ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)) {
            ip = request.getRemoteAddr();
        }
        return "0:0:0:0:0:0:0:1".equals(ip) ? "127.0.0.1" : HtmlUtil.cleanHtmlTag(ip);
    }

    /** 判断是否为内网地址或本机地址。 */
    public static boolean internalIp(String ip) {
        byte[] addr = textToNumericFormatV4(ip);
        return internalIp(addr) || "127.0.0.1".equals(ip);
    }

    private static boolean internalIp(byte[] addr) {
        byte b;
        if (Validator.isNull(addr) || addr.length < 2) {
            return true;
        }
        byte b0 = addr[0];
        byte b1 = addr[1];
        switch (b0) {
            case -84:
                if (b1 >= 16 && b1 <= 31) {
                    return true;
                }
                b = b1;
                break;
            case -64:
                b = b1;
                break;
            case 10:
                return true;
            default:
                return false;
        }
        switch (b) {
            case -88:
                break;
        }
        return true;
    }

    /** 将 IPv4 文本转换为 4 字节数组。 */
    public static byte[] textToNumericFormatV4(String text) {
        if (text.length() == 0) {
            return null;
        }
        byte[] bytes = new byte[4];
        String[] elements = text.split("\\.", -1);
        try {
            switch (elements.length) {
                case 1:
                    long l = Long.parseLong(elements[0]);
                    if (l < 0 || l > BodyPartID.bodyIdMax) {
                        return null;
                    }
                    bytes[0] = (byte) ((l >> 24) & 255);
                    bytes[1] = (byte) (((l & 16777215) >> 16) & 255);
                    bytes[2] = (byte) (((l & 65535) >> 8) & 255);
                    bytes[3] = (byte) (l & 255);
                    break;
                case 2:
                    long l2 = Integer.parseInt(elements[0]);
                    if (l2 < 0 || l2 > 255) {
                        return null;
                    }
                    bytes[0] = (byte) (l2 & 255);
                    long l3 = Integer.parseInt(elements[1]);
                    if (l3 < 0 || l3 > 16777215) {
                        return null;
                    }
                    bytes[1] = (byte) ((l3 >> 16) & 255);
                    bytes[2] = (byte) (((l3 & 65535) >> 8) & 255);
                    bytes[3] = (byte) (l3 & 255);
                    break;
                case 3:
                    for (int i = 0; i < 2; i++) {
                        long l4 = Integer.parseInt(elements[i]);
                        if (l4 < 0 || l4 > 255) {
                            return null;
                        }
                        bytes[i] = (byte) (l4 & 255);
                    }
                    long l5 = Integer.parseInt(elements[2]);
                    if (l5 < 0 || l5 > 65535) {
                        return null;
                    }
                    bytes[2] = (byte) ((l5 >> 8) & 255);
                    bytes[3] = (byte) (l5 & 255);
                    break;
                case 4:
                    for (int i2 = 0; i2 < 4; i2++) {
                        long l6 = Integer.parseInt(elements[i2]);
                        if (l6 < 0 || l6 > 255) {
                            return null;
                        }
                        bytes[i2] = (byte) (l6 & 255);
                    }
                    break;
                default:
                    return null;
            }
            return bytes;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    /** 获取本机 IP。 */
    public static String getHostIp() {
        try {
            return InetAddress.getLocalHost().getHostAddress();
        } catch (UnknownHostException e) {
            return "127.0.0.1";
        }
    }

    /** 获取本机主机名。 */
    public static String getHostName() {
        try {
            return InetAddress.getLocalHost().getHostName();
        } catch (UnknownHostException e) {
            return "未知";
        }
    }
}
