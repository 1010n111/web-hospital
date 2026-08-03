package com.hospital.server.utils;

import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUnit;
import cn.hutool.core.date.DateUtil;
import org.apache.commons.lang3.time.DateFormatUtils;

import java.lang.management.ManagementFactory;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * 日期格式化、解析与时间差计算工具。
 */
public class DateUtils extends org.apache.commons.lang3.time.DateUtils {
    public static String YYYY = DatePattern.NORM_YEAR_PATTERN;
    public static String YYYY_MM = DatePattern.NORM_MONTH_PATTERN;
    public static String YYYY_MM_DD = "yyyy-MM-dd";
    public static String YYYYMMDDHHMMSS = DatePattern.PURE_DATETIME_PATTERN;
    public static String YYYY_MM_DD_HH_MM_SS = "yyyy-MM-dd HH:mm:ss";
    private static final String[] parsePatterns = {"yyyy-MM-dd", "yyyy-MM-dd HH:mm:ss", DatePattern.NORM_DATETIME_MINUTE_PATTERN, DatePattern.NORM_MONTH_PATTERN, "yyyy/MM/dd", "yyyy/MM/dd HH:mm:ss", "yyyy/MM/dd HH:mm", "yyyy/MM", "yyyy.MM.dd", "yyyy.MM.dd HH:mm:ss", "yyyy.MM.dd HH:mm", "yyyy.MM"};

    public static Date getNowDate() {
        return new Date();
    }

    public static String getDate() {
        return dateTimeNow(YYYY_MM_DD);
    }

    public static final String getTime() {
        return dateTimeNow(YYYY_MM_DD_HH_MM_SS);
    }

    public static final String dateTimeNow() {
        return dateTimeNow(YYYYMMDDHHMMSS);
    }

    public static final String dateTimeNow(final String format) {
        return parseDateToStr(format, new Date());
    }

    public static final String dateTime(final Date date) {
        return parseDateToStr(YYYY_MM_DD, date);
    }

    public static final String parseDateToStr(final String format, final Date date) {
        return new SimpleDateFormat(format).format(date);
    }

    public static final Date dateTime(final String format, final String ts) {
        try {
            return new SimpleDateFormat(format).parse(ts);
        } catch (ParseException e) {
            throw new RuntimeException(e);
        }
    }

    public static final String datePath() {
        Date now = new Date();
        return DateFormatUtils.format(now, "yyyy/MM/dd");
    }

    public static final String dateTime() {
        Date now = new Date();
        return DateFormatUtils.format(now, DatePattern.PURE_DATE_PATTERN);
    }

    public static Date parseDate(Object str) {
        if (str == null) {
            return null;
        }
        try {
            return parseDate(str.toString(), parsePatterns);
        } catch (ParseException e) {
            return null;
        }
    }

    public static Date getServerStartDate() {
        long time = ManagementFactory.getRuntimeMXBean().getStartTime();
        return new Date(time);
    }

    public static String getDatePoor(Date endDate, Date nowDate) {
        long diff = endDate.getTime() - nowDate.getTime();
        long day = diff / 86400000;
        long hour = (diff % 86400000) / 3600000;
        long min = ((diff % 86400000) % 3600000) / 60000;
        return day + "天" + hour + "小时" + min + "分钟";
    }

    public static Integer compareDate(String tmpDateStr, String referenceDateStr) {
        Date tmpDate = DateUtil.parse(tmpDateStr, "yyyy-MM-dd");
        Date referenceDate = DateUtil.parse(referenceDateStr, "yyyy-MM-dd");
        long between = DateUtil.between(tmpDate, referenceDate, DateUnit.DAY);
        if (between > 0) {
            return 1;
        }
        if (between < 0) {
            return -1;
        }
        return 0;
    }
}
