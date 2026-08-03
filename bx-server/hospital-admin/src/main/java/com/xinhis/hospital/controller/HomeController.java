package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.service.HomeService;
import org.apache.xmlbeans.XmlErrorCodes;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Date;
import java.util.HashMap;
import java.util.Map;

/**
 * 首页统计控制器。
 */
@RequestMapping({"/home"})
@RestController
@RequiredArgsConstructor
public class HomeController {

    private final HomeService homeService;

    /**
     * 获取首页今日汇总信息。
     */
    @GetMapping({"/today"})
    public AjaxResult getTodayInfos() {
        return AjaxResult.success(this.homeService.getTodaySummary());
    }

    /**
     * 获取门诊科室统计。
     */
    @GetMapping({"/outpatient/dept"})
    public AjaxResult getOutpatientByDept() {
        new HashMap();
        return AjaxResult.success(null);
    }

    /**
     * 获取挂号科室统计。
     */
    @GetMapping({"/reg/dept"})
    public AjaxResult getRegisterByDept() {
        return AjaxResult.success(null);
    }

    /**
     * 获取费用类型统计。
     */
    @GetMapping({"/fee/kind"})
    public AjaxResult getTotalFeeByType() {
        return AjaxResult.success(null);
    }

    /**
     * 获取今日排班统计。
     */
    @GetMapping({"/today/schedule"})
    public AjaxResult getScheduleCountByDate() {
        return AjaxResult.success(null);
    }

    /**
     * 获取挂号日期统计。
     */
    @GetMapping({"/reg/date"})
    public AjaxResult getRegisterByDate() {
        Map<String, Object> condition = new HashMap<>();
        condition.put(XmlErrorCodes.DATE, new Date());
        return AjaxResult.success(null);
    }
}
