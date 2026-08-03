package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.model.RegisterRecord;
import com.xinhis.hospital.service.RegisterRecordService;
import com.xinhis.hospital.utils.PageUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 挂号记录查询接口。
 */
@RequestMapping({"/t/register-record"})
@RestController
@RequiredArgsConstructor
public class RegisterRecordController extends BaseController {

    private final RegisterRecordService registerRecordService;

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 查询挂号记录列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:register-record:list')")
    public TableDataInfo list(RegisterRecord registerRecord) {
        LambdaQueryWrapper lqw = new LambdaQueryWrapper<RegisterRecord>()
                .eq(StringUtils.isNoneBlank(registerRecord.getDeptName()), RegisterRecord::getDeptName, registerRecord.getDeptName())
                .eq(StringUtils.isNoneBlank(registerRecord.getDoctorName()), RegisterRecord::getDoctorName, registerRecord.getDoctorName())
                .eq(StringUtils.isNoneBlank(registerRecord.getPatientName()), RegisterRecord::getPatientName, registerRecord.getPatientName())
                .orderByDesc(RegisterRecord::getId);
        Page page = this.registerRecordService.page(PageUtils.buildPage(), lqw);
        return PageUtils.buildDataInfo(page);
    }
}
