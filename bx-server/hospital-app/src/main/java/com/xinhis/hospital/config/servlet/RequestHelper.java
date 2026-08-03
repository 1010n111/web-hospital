package com.xinhis.hospital.config.servlet;

import com.google.common.net.HttpHeaders;
import com.xinhis.hospital.core.StringHelper;
import org.apache.commons.lang3.StringUtils;

import javax.servlet.http.HttpServletRequest;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;
import java.util.stream.Stream;

/**
 * HttpServletRequest 参数读取工具，统一处理空值、类型转换和分页默认值。
 */
public class RequestHelper {
    private final HttpServletRequest request;

    public RequestHelper(HttpServletRequest request) {
        this.request = request;
    }

    public Integer getPageSize() {
        Integer pageSize = getInteger("pageSize", 10);
        if (pageSize.intValue() <= 0) {
            pageSize = 10;
        }
        return pageSize;
    }

    public Integer getPageIndex() {
        Integer pageIndex = getInteger("pageIndex", 1);
        if (pageIndex.intValue() <= 0) {
            pageIndex = 1;
        }
        return pageIndex;
    }

    public String getString(String name, String defaultVal) {
        String val = StringUtils.trimToNull(this.request.getParameter(name));
        return val == null ? defaultVal : val;
    }

    public Boolean getBoolean(String name, Boolean defaultVal) {
        String val = StringUtils.trimToNull(this.request.getParameter(name));
        return Boolean.valueOf(val == null ? defaultVal.booleanValue() : "true".equalsIgnoreCase(val));
    }

    public Integer getInteger(String name, Integer defaultVal) {
        String val = StringUtils.trimToNull(this.request.getParameter(name));
        return StringHelper.toInteger(val, defaultVal);
    }

    public <T extends Enum<T>> T getEnum(String str, Class<T> cls, T t) {
        return StringHelper.toEnum(StringUtils.trimToNull(this.request.getParameter(str)), cls, t);
    }

    public List<Integer> getIntegerArray(String name, List<Integer> defaultVal) {
        String val = StringUtils.trimToNull(this.request.getParameter(name));
        if (StringUtils.isBlank(val)) {
            return defaultVal;
        }
        // 兼容前端以英文逗号提交的多选参数，例如 ids=1,2,3。
        return Stream.of(val.split(",")).map(StringUtils::trimToEmpty).filter((v0) -> {
            return StringUtils.isNotBlank(v0);
        }).map(StringHelper::toInteger).filter((v0) -> {
            return Objects.nonNull(v0);
        }).collect(Collectors.toList());
    }

    public List<Long> getLongArray(String name, List<Long> defaultVal) {
        String val = StringUtils.trimToNull(this.request.getParameter(name));
        if (StringUtils.isBlank(val)) {
            return defaultVal;
        }
        // 兼容前端以英文逗号提交的多选参数，例如 ids=1,2,3。
        return Stream.of(val.split(",")).map(StringUtils::trimToEmpty).filter((v0) -> {
            return StringUtils.isNotBlank(v0);
        }).map(StringHelper::toLong).filter((v0) -> {
            return Objects.nonNull(v0);
        }).collect(Collectors.toList());
    }

    public Double getDouble(String name, Double defaultVal) {
        String val = StringUtils.trimToNull(this.request.getParameter(name));
        return StringHelper.toDouble(val, defaultVal);
    }

    public Long getLong(String name, Long defaultVal) {
        String val = StringUtils.trimToNull(this.request.getParameter(name));
        return StringHelper.toLong(val, defaultVal);
    }

    public BigDecimal getBigDecimal(String name, BigDecimal defaultVal) {
        String val = StringUtils.trimToNull(this.request.getParameter(name));
        return StringHelper.toBigDecimal(val, defaultVal);
    }

    public Date getDate(String name, SimpleDateFormat dateFormat, Date defaultVal) {
        String val = StringUtils.trimToNull(this.request.getParameter(name));
        return StringHelper.toDate(val, dateFormat, defaultVal);
    }

    public Integer getIntegerWithHeader(String name, Integer defaultVal) {
        String val = StringUtils.trimToNull(this.request.getHeader(name));
        return StringHelper.toInteger(val, defaultVal);
    }

    public Long getLongWithHeader(String name, Long defaultVal) {
        String val = StringUtils.trimToNull(this.request.getHeader(name));
        return StringHelper.toLong(val, defaultVal);
    }

    public String getStringWithHeader(String name, String defaultVal) {
        String val = StringUtils.trimToNull(this.request.getHeader(name));
        return val == null ? defaultVal : val;
    }

    public String getIpAddress() {
        String ip = this.request.getHeader(HttpHeaders.X_FORWARDED_FOR);
        if (StringUtils.isNotEmpty(ip) && !"unKnown".equalsIgnoreCase(ip)) {
            int index = ip.indexOf(",");
            if (index != -1) {
                return ip.substring(0, index);
            }
            return ip;
        }
        String ip2 = this.request.getHeader("X-Real-IP");
        if (StringUtils.isNotEmpty(ip2) && !"unKnown".equalsIgnoreCase(ip2)) {
            return ip2;
        }
        return this.request.getRemoteAddr();
    }
}
