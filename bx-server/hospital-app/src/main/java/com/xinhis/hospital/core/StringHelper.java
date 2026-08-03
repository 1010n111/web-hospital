package com.xinhis.hospital.core;

import cn.hutool.core.codec.Base64Decoder;
import org.apache.commons.lang3.StringUtils;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Objects;
import java.util.regex.Pattern;
import java.util.stream.Collectors;
import java.util.stream.Stream;

/**
 * 字符串转换与格式校验工具类。
 */
public class StringHelper {
    /**
     * 将 Base64 图片字符串转换为字节数组。
     */
    public static byte[] base64ImgStrToByte(String base64ImageStr) {
        if (StringUtils.isBlank(base64ImageStr)) {
            return null;
        }
        if (base64ImageStr.contains(",")) {
            String[] strArray = base64ImageStr.split(",");
            if (strArray.length <= 1) {
                return null;
            }
            base64ImageStr = strArray[1];
        }
        byte[] result = Base64Decoder.decode(base64ImageStr);
        for (int i = 0; i < result.length; i++) {
            if (result[i] < 0) {
                int i2 = i;
                result[i2] = (byte) (result[i2] + 256);
            }
        }
        return result;
    }

    /**
     * 校验手机号格式是否为 11 位数字。
     */
    public static boolean isMobileNumber(String mobile) {
        Pattern pattern = Pattern.compile("^[1][0-9]{10}$");
        boolean matches = pattern.matcher(mobile).matches();
        return matches;
    }

    /**
     * 判断字符串是否匹配任一枚举值。
     */
    public static <E> boolean isEnumAny(String val, E... enums) {
        if (StringUtils.isBlank(val) || enums.length == 0) {
            return false;
        }
        List<String> strList = Stream.of((Object[]) enums).filter(Objects::nonNull).map((v0) -> {
            return v0.toString();
        }).collect(Collectors.toList());
        for (String str : strList) {
            if (val.equals(str)) {
                return true;
            }
        }
        return false;
    }

    /**
     * 将字符串转换为 Integer，失败时返回默认值。
     */
    public static Integer toInteger(String val, Integer defaultVal) {
        if (StringUtils.isBlank(val)) {
            return defaultVal;
        }
        try {
            return Integer.valueOf(val);
        } catch (Exception e) {
            return defaultVal;
        }
    }

    /**
     * 将字符串转换为 Integer，失败时返回 null。
     */
    public static Integer toInteger(String val) {
        return toInteger(val, null);
    }

    /**
     * 将字符串转换为 Double，失败时返回默认值。
     */
    public static Double toDouble(String val, Double defaultVal) {
        if (StringUtils.isBlank(val)) {
            return defaultVal;
        }
        try {
            return Double.valueOf(val);
        } catch (Exception e) {
            return defaultVal;
        }
    }

    /**
     * 将字符串转换为 Long，失败时返回默认值。
     */
    public static Long toLong(String val, Long defaultVal) {
        if (StringUtils.isBlank(val)) {
            return defaultVal;
        }
        try {
            return Long.valueOf(val);
        } catch (Exception e) {
            return defaultVal;
        }
    }

    /**
     * 将字符串转换为 Long，失败时返回 null。
     */
    public static Long toLong(String val) {
        return toLong(val, null);
    }

    /**
     * 将字符串转换为 BigDecimal，失败时返回默认值。
     */
    public static BigDecimal toBigDecimal(String val, BigDecimal defaultVal) {
        if (StringUtils.isBlank(val)) {
            return defaultVal;
        }
        try {
            return new BigDecimal(val);
        } catch (Exception e) {
            return defaultVal;
        }
    }

    /**
     * 按指定格式将字符串转换为 Date，失败时返回默认值。
     */
    public static Date toDate(String val, SimpleDateFormat dateFormat, Date defaultVal) {
        if (StringUtils.isBlank(val)) {
            return defaultVal;
        }
        try {
            return dateFormat.parse(val);
        } catch (Exception e) {
            return defaultVal;
        }
    }

    /**
     * 将字符串转换为枚举，失败时返回默认值。
     */
    public static <T extends Enum<T>> T toEnum(String str, Class<T> cls, T t) {
        if (StringUtils.isBlank(str)) {
            return t;
        }
        try {
            return Enum.valueOf(cls, str);
        } catch (Exception e) {
            return t;
        }
    }

    /**
     * 校验邮箱格式。
     */
    public static boolean isEmail(String email) {
        return Pattern.compile("^(\\w)+(\\.\\w+)*@(\\w)+((\\.\\w+)+)$").matcher(email).matches();
    }
}
