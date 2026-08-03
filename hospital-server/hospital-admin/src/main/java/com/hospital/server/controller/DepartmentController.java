package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.bean.BeanUtil;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.model.Department;
import com.hospital.server.service.DepartmentService;
import com.hospital.server.vo.DepartmentVo;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 科室管理控制器。
 */
@RequestMapping({"/t/department"})
@RestController
@RequiredArgsConstructor
public class DepartmentController extends BaseController {

    private final DepartmentService departmentService;

    /**
     * 分页查询科室列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:department:list')")
    public TableDataInfo list(Department department) {
        TableDataInfo<Department> pageInfo = this.departmentService.findDepartmentPageInfo(department);
        return pageInfo;
    }

    /**
     * 按关键字查询科室。
     */
    @RequestMapping({"/searchByKeyword"})
    public TableDataInfo searchByKeyword(@RequestParam("keyword") String keyword) {
        Department department = new Department();
        department.setDeptName(keyword);
        TableDataInfo<Department> pageInfo = this.departmentService.findDepartmentPageInfo(department);
        return pageInfo;
    }

    /**
     * 根据ID查询科室。
     */
    @RequestMapping({"/getById"})
    public AjaxResult getById(Long id) {
        Department department = this.departmentService.getById(id);
        return AjaxResult.success(department);
    }

    /**
     * 修改科室信息。
     */
    @PostMapping({"/update"})
    @PreAuthorize("@ss.hasPermi('t:department:update')")
    public AjaxResult update(DepartmentVo departmentVo) {
        Department t = new Department();
        BeanUtil.copyProperties(departmentVo, t);
        return toAjax(this.departmentService.updateById(t));
    }

    /**
     * 同步HIS科室数据。
     */
    @RequestMapping({"/syncHis"})
    @PreAuthorize("@ss.hasPermi('t:department:sync')")
    public AjaxResult syncHis() {
        this.departmentService.syncHis();
        return AjaxResult.success();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 获取门诊科室列表。
     */
    @RequestMapping({"/getOutpatientDepts"})
    public AjaxResult getOutpatientDepts() {
        List<Department> list = this.departmentService.list(new LambdaQueryWrapper<Department>().eq(Department::getDeptType, 1).eq(Department::getStatus, 0));
        return AjaxResult.success(list);
    }
}
