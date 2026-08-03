package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.bean.BeanUtil;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.dto.DoctorQueryDTO;
import com.hospital.server.model.Doctor;
import com.hospital.server.service.DepartmentService;
import com.hospital.server.service.DoctorService;
import com.hospital.server.vo.DoctorVo;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 医生管理控制器。
 */
@RequestMapping({"/t/doctor"})
@RestController
@RequiredArgsConstructor
public class DoctorController extends BaseController {

    private final DepartmentService departmentService;

    private final DoctorService doctorService;

    /**
     * 分页查询医生列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:doctor:list')")
    public TableDataInfo list(DoctorQueryDTO doctor) {
        return this.doctorService.findListPage(doctor);
    }

    /**
     * 获取科室下拉选项。
     */
    @RequestMapping({"/getDeptOptions"})
    @PreAuthorize("@ss.hasPermi('t:doctor:list')")
    public AjaxResult getDeptOptions() {
        return AjaxResult.success(this.departmentService.getDepartmentOptions());
    }

    /**
     * 根据ID查询医生。
     */
    @RequestMapping({"/getById"})
    public AjaxResult getById(Long id) {
        Doctor doctor = this.doctorService.getById(id);
        return AjaxResult.success(doctor);
    }

    /**
     * 修改医生信息。
     */
    @PostMapping({"/update"})
    @PreAuthorize("@ss.hasPermi('t:doctor:update')")
    public AjaxResult update(DoctorVo doctorVo) {
        Doctor t = new Doctor();
        BeanUtil.copyProperties(doctorVo, t);
        return toAjax(this.doctorService.updateById(t));
    }

    /**
     * 修改医生状态。
     */
    @PostMapping({"/changeStatus"})
    @PreAuthorize("@ss.hasPermi('t:doctor:update')")
    public AjaxResult changeStatus(Long id, Integer status) {
        Doctor doctor = this.doctorService.getById(id);
        doctor.setStatus(status);
        return toAjax(this.doctorService.updateById(doctor));
    }

    /**
     * 获取指定HIS科室下的医生列表。
     */
    @RequestMapping({"/getDeptDoctors"})
    public AjaxResult getDeptDoctors(String hisDeptId) {
        List<Doctor> list = this.doctorService.getDoctorListByHisDeptId(hisDeptId);
        return AjaxResult.success(list);
    }

    /**
     * 同步HIS医生数据。
     */
    @RequestMapping({"/syncHis"})
    @PreAuthorize("@ss.hasPermi('t:doctor:sync')")
    public AjaxResult syncHis() {
        this.logger.info("开始同步His医生信息....");
        this.doctorService.syncHis();
        return AjaxResult.success();
    }
}
