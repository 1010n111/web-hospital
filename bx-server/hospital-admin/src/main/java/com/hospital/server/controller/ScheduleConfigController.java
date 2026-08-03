package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.date.DateUtil;
import com.alibaba.fastjson.JSON;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.base.BaseController;
import com.hospital.server.exception.CustomException;
import com.hospital.server.model.ScheduleConfig;
import com.hospital.server.service.ScheduleConfigService;
import com.hospital.server.vo.ScheduleConfigVo;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 排班时间段配置接口。
 */
@RequestMapping({"/t/schedule/config"})
@RestController
@RequiredArgsConstructor
public class ScheduleConfigController extends BaseController {

    private final ScheduleConfigService scheduleConfigService;

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 查询排班时间段列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:schedule:config:list')")
    public AjaxResult list(ScheduleConfig config) {
        return AjaxResult.success(this.scheduleConfigService.list(new LambdaQueryWrapper<ScheduleConfig>().eq(config.getStatus() != null, ScheduleConfig::getStatus, config.getStatus()).eq(config.getVisitType() != null, ScheduleConfig::getVisitType, config.getVisitType())));
    }

    /**
     * 根据ID查询时间段配置。
     */
    @RequestMapping({"/getById"})
    public AjaxResult getById(Long id) {
        return AjaxResult.success(this.scheduleConfigService.getById(id));
    }

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 根据就诊类型查询当前时间段配置。
     */
    @RequestMapping({"/getScheduleConfig"})
    public AjaxResult getScheduleConfig(Integer visitType) {
        ScheduleConfig config = this.scheduleConfigService.getOne(new LambdaQueryWrapper<ScheduleConfig>().eq(ScheduleConfig::getStatus, 0).eq(ScheduleConfig::getVisitType, visitType));
        return AjaxResult.success(config);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 新增时间段配置。
     */
    @PostMapping({"/save"})
    @PreAuthorize("@ss.hasPermi('t:schedule:config:save')")
    public AjaxResult save(ScheduleConfigVo vo) {
        if (this.scheduleConfigService.getScheduleConfigByType(vo.getVisitType()) != null) {
            throw new CustomException("当前时间段已经存在");
        }
        ScheduleConfig t = new ScheduleConfig();
        BeanUtil.copyProperties(vo, t);
        t.setBeginTime(DateUtil.parse(vo.getBeginTime(), "HH:mm"));
        t.setEndTime(DateUtil.parse(vo.getEndTime(), "HH:mm"));
        List<ScheduleConfig> list = this.scheduleConfigService.list(new LambdaQueryWrapper<ScheduleConfig>().eq(ScheduleConfig::getStatus, 0));
        for (ScheduleConfig config : list) {
            if (t.getBeginTime().compareTo(config.getBeginTime()) > 0 && t.getBeginTime().compareTo(config.getEndTime()) < 0) {
                throw new CustomException("开始时间的区间已经存在！");
            }
            if (t.getEndTime().compareTo(config.getBeginTime()) > 0 && t.getEndTime().compareTo(config.getEndTime()) < 0) {
                throw new CustomException("结束时间的区间已经存在！");
            }
        }
        return toAjax(this.scheduleConfigService.save(t));
    }

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 修改时间段配置。
     */
    @PostMapping({"/update"})
    @PreAuthorize("@ss.hasPermi('t:schedule:config:update')")
    public AjaxResult update(ScheduleConfigVo vo) {
        this.logger.info(JSON.toJSONString(vo));
        ScheduleConfig t = this.scheduleConfigService.getById(vo.getId());
        ScheduleConfig config1 = this.scheduleConfigService.getScheduleConfigByType(vo.getVisitType());
        if (config1 != null && !config1.getId().equals(t.getId())) {
            throw new CustomException("当前时间段已经存在");
        }
        List<ScheduleConfig> list = this.scheduleConfigService.list(new LambdaQueryWrapper<ScheduleConfig>().eq(ScheduleConfig::getStatus, 0));
        for (ScheduleConfig config : list) {
            if (!config.getId().equals(config1.getId())) {
                if (t.getBeginTime().compareTo(config.getBeginTime()) > 0 && t.getBeginTime().compareTo(config.getEndTime()) < 0) {
                    throw new CustomException("开始时间的区间已经存在");
                }
                if (t.getEndTime().compareTo(config.getBeginTime()) > 0 && t.getEndTime().compareTo(config.getEndTime()) < 0) {
                    throw new CustomException("结束时间的区间已经存在");
                }
            }
        }
        BeanUtil.copyProperties(vo, t);
        t.setBeginTime(DateUtil.parse(vo.getBeginTime(), "HH:mm"));
        t.setEndTime(DateUtil.parse(vo.getEndTime(), "HH:mm"));
        return toAjax(this.scheduleConfigService.updateById(t));
    }

    /**
     * 删除时间段配置。
     */
    @PostMapping({"/removeById"})
    @PreAuthorize("@ss.hasPermi('t:schedule:config:remove')")
    public AjaxResult removeById(Long id) {
        return toAjax(this.scheduleConfigService.removeById(id));
    }
}
