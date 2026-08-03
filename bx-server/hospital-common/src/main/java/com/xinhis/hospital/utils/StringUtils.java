package com.xinhis.hospital.utils;

import java.util.HashMap;
import java.util.Map;

/**
 * 通用字符串辅助工具。
 */
public final class StringUtils {
    private static final Map<String, String> FULL_WIDTH_NUMBERS = new HashMap();
    private static final String EMPTY = "";

    static {
        FULL_WIDTH_NUMBERS.put("０", "0");
        FULL_WIDTH_NUMBERS.put("１", "1");
        FULL_WIDTH_NUMBERS.put("２", "2");
        FULL_WIDTH_NUMBERS.put("３", "3");
        FULL_WIDTH_NUMBERS.put("４", "4");
        FULL_WIDTH_NUMBERS.put("５", "5");
        FULL_WIDTH_NUMBERS.put("６", "6");
        FULL_WIDTH_NUMBERS.put("７", "7");
        FULL_WIDTH_NUMBERS.put("８", "8");
        FULL_WIDTH_NUMBERS.put("９", "9");
    }

    private StringUtils() {
    }

    public static String replaceFullWidthNumbers(String str) {
        if (str == null || "".equals(str)) {
            return "";
        }
        String retValue = str;
        for (String fullWidthNumber : FULL_WIDTH_NUMBERS.keySet()) {
            if (retValue.contains(fullWidthNumber)) {
                retValue = retValue.replaceAll(fullWidthNumber, FULL_WIDTH_NUMBERS.get(fullWidthNumber));
            }
        }
        return retValue;
    }

    public static boolean checkVerifyCode(String bankVerifyCode, String checkVerifyCode) {
        if (bankVerifyCode == null || "".equals(bankVerifyCode)) {
            return false;
        }
        String verifyCode = replaceFullWidthNumbers(bankVerifyCode).trim().replaceAll("\u3000", "").replaceAll(" ", "");
        return verifyCode.contains(checkVerifyCode);
    }

    public static String byte2HexStr(byte[] buf) {
        StringBuffer sb = new StringBuffer();
        for (byte b : buf) {
            String hex = Integer.toHexString(b & 255);
            if (hex.length() == 1) {
                hex = '0' + hex;
            }
            sb.append(hex.toUpperCase());
        }
        return sb.toString();
    }

    public static byte[] hex2Byte(String hexStr) {
        if (hexStr.length() < 1) {
            return null;
        }
        byte[] result = new byte[hexStr.length() / 2];
        for (int i = 0; i < hexStr.length() / 2; i++) {
            int high = Integer.parseInt(hexStr.substring(i * 2, (i * 2) + 1), 16);
            int low = Integer.parseInt(hexStr.substring((i * 2) + 1, (i * 2) + 2), 16);
            result[i] = (byte) ((high * 16) + low);
        }
        return result;
    }

    public static String trimRight(String str) {
        if (str == null || str.equals("")) {
            return str;
        }
        return str.replaceAll("[ ]+$", "");
    }

    public static String trimLeft(String str) {
        if (str == null || str.equals("")) {
            return str;
        }
        return str.replaceAll("^[ ]+", "");
    }
}
