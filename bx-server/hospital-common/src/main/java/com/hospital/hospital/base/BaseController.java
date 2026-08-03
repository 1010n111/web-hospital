package com.hospital.server.base;

import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.StrUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.InitBinder;

import java.beans.PropertyEditorSupport;
import java.util.Date;

public class BaseController {
    /**
     * 子类可用于边界层诊断；本基类不做通用请求日志，避免噪声和敏感信息外泄。
     */
    protected final Logger logger = LoggerFactory.getLogger(getClass());

    @InitBinder
    public void initBinder(WebDataBinder binder) {
        binder.registerCustomEditor(Date.class, new PropertyEditorSupport() { // from class: com.hospital.server.base.BaseController.1
            public void setAsText(String text) {
                setValue(DateUtil.parseDate(text));
            }
        });
    }

    protected AjaxResult toAjax(int rows) {
        return rows > 0 ? AjaxResult.success() : AjaxResult.error();
    }

    protected AjaxResult toAjax(boolean result) {
        return result ? success() : error();
    }

    public AjaxResult success() {
        return AjaxResult.success();
    }

    public AjaxResult error() {
        return AjaxResult.error();
    }

    public AjaxResult success(String message) {
        return AjaxResult.success(message);
    }

    public AjaxResult error(String message) {
        return AjaxResult.error(message);
    }

    /**
     * 跳转前缀；调用方应避免记录或暴露未校验的重定向目标。
     */
    public String redirect(String url) {
        return StrUtil.format("redirect:{}", url);
    }
}
