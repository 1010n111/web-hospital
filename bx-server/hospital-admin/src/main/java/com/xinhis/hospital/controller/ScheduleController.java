package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.date.DateUtil;
import com.alibaba.fastjson.JSON;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.xinhis.hospital.annotation.RepeatSubmit;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.dto.BatchScheduleDTO;
import com.xinhis.hospital.model.Department;
import com.xinhis.hospital.model.RegisterType;
import com.xinhis.hospital.model.ScheduleInfo;
import com.xinhis.hospital.service.DepartmentService;
import com.xinhis.hospital.service.RegisterTypeService;
import com.xinhis.hospital.service.ScheduleDetailService;
import com.xinhis.hospital.service.ScheduleService;
import com.xinhis.hospital.utils.RedisCache;
import com.xinhis.hospital.vo.BatchAddNumVo;
import com.xinhis.hospital.vo.CopyVo;
import com.xinhis.hospital.vo.ScheduleInfoVo;
import com.xinhis.hospital.vo.ScheduleVo;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.validation.Valid;
import java.util.List;
import java.util.Map;

/**
 * 排班管理接口。
 */
@RequestMapping({"/t/schedule"})
@RestController
@RequiredArgsConstructor
public class ScheduleController extends BaseController {
    private static final Logger log = LoggerFactory.getLogger(ScheduleController.class);

    private final ScheduleService scheduleService;

    private final ScheduleDetailService scheduleDetailService;

    private final RegisterTypeService registerTypeService;

    private final DepartmentService departmentService;

    private final RedisCache redisCache;

    /**
     * 根据排班ID查询排班信息。
     */
    @RequestMapping({"/getById"})
    public AjaxResult getById(Integer id) {
        return AjaxResult.success(this.scheduleService.getById(id));
    }

    /**
     * 查询排班计划列表。
     */
    @RequestMapping({"/planlist"})
    public TableDataInfo planlist(ScheduleVo scheduleVo) {
        return this.scheduleService.getScheduleInfoList(scheduleVo);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 新增排班。
     */
    @RequestMapping({"/save"})
    @RepeatSubmit
    public AjaxResult save(ScheduleInfoVo scheduleInfoVo) {
        ScheduleInfo t = new ScheduleInfo();
        BeanUtil.copyProperties(scheduleInfoVo, t);
        if (t.getDeptId() == null && StringUtils.isNotBlank(scheduleInfoVo.getHisDeptId())) {
            Department department = this.departmentService.getDepartmentByHisId(scheduleInfoVo.getHisDeptId());
            if (department != null) {
                t.setDeptId(department.getId());
            }
        }
        t.setBeginTime(DateUtil.parse(scheduleInfoVo.getBeginTime(), "HH:mm"));
        t.setEndTime(DateUtil.parse(scheduleInfoVo.getEndTime(), "HH:mm"));
        t.setSource(1);
        RegisterType registerType = this.registerTypeService.getOne(new LambdaQueryWrapper<RegisterType>().eq(RegisterType::getHisRegTypeId, scheduleInfoVo.getRegTypeId()));
        t.setRegTypeName(registerType != null ? registerType.getName() : "");
        t.setRegFee(registerType.getRegisterFee());
        t.setCheckFee(registerType.getCheckFee());
        return toAjax(this.scheduleService.saveSchedule(t));
    }

    /**
     * 批量新增排班。
     */
    @PostMapping({"/batch-save"})
    public AjaxResult batchSave(@Valid @RequestBody BatchScheduleDTO batchScheduleDTO) {
        int successCount = this.scheduleService.batchSaveSchedule(batchScheduleDTO);
        return AjaxResult.success("成功排班", Integer.valueOf(successCount));
    }

    /**
     * 撤销排班。
     */
    @RequestMapping({"/revoke"})
    public AjaxResult revoke(Integer scheduleId) {
        return AjaxResult.success(Boolean.valueOf(this.scheduleService.revokeSchedule(scheduleId)));
    }

    /**
     * 批量增加排班号源。
     */
    @RequestMapping({"/batchAddNum"})
    @RepeatSubmit
    public AjaxResult batchAddNum(String jsonStr) {
        if (StringUtils.isBlank(jsonStr)) {
            return AjaxResult.error("非法操作");
        }
        List<BatchAddNumVo> list = JSON.parseArray(jsonStr, BatchAddNumVo.class);
        return AjaxResult.success(Integer.valueOf(this.scheduleService.batchAddNum(list)));
    }

    /**
     * 查询未排班日期。
     */
    @RequestMapping({"/getNotScheduleDates"})
    public AjaxResult getNotScheduleDates(Integer id) {
        List<Map<String, Object>> list = this.scheduleService.getNotScheduleDates(id);
        return AjaxResult.success(list);
    }

    /**
     * 复制排班。
     */
    @RequestMapping({"/copy"})
    @RepeatSubmit
    public AjaxResult copy(CopyVo copyVo) {
        return toAjax(this.scheduleService.copy(copyVo));
    }

    /**
     * 停诊排班。
     */
    @RequestMapping({"/stop"})
    public AjaxResult stop(Integer id, String reason) {
        return toAjax(this.scheduleService.stop(id, reason));
    }

    /**
     * 替换排班医生。
     */
    @RequestMapping({"/replace"})
    public AjaxResult replace(Integer id, Integer doctorId, String reason) {
        return toAjax(this.scheduleService.replace(id, doctorId, reason));
    }

    /**
     * 查询排班明细。
     */
    @RequestMapping({"/getScheduleDetails"})
    public AjaxResult getScheduleDetails(Integer scheduleId) {
        List<Map<String, Object>> list = this.scheduleDetailService.getScheduleDetails(scheduleId);
        return AjaxResult.success(list);
    }

    /**
     * 同步 HIS 医生排班。
     */
    @RequestMapping({"/syncHisDoctorPlan"})
    public AjaxResult syncHisDoctorPlan() {
        if (this.redisCache.getCacheObject(ScheduleService.syncHisDoctorPlanKey) != null) {
            return AjaxResult.error("同步任务正在执行，请稍后再试！");
        }
        this.scheduleService.syncHisDoctorPlan();
        return AjaxResult.success();
    }
}
