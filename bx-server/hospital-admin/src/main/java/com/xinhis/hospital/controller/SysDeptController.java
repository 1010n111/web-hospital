package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.util.ArrayUtil;
import cn.hutool.core.util.StrUtil;
import com.xinhis.hospital.annotation.Log;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.enums.BusinessType;
import com.xinhis.hospital.model.SysDept;
import com.xinhis.hospital.service.SysDeptService;
import com.xinhis.hospital.utils.SecurityUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/**
 * 部门管理控制器。
 */
@RequestMapping({"/system/dept"})
@RestController
@RequiredArgsConstructor
public class SysDeptController extends BaseController {

    private final SysDeptService deptService;

    /**
     * 获取部门列表。
     */
    @GetMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('system:dept:list')")
    public AjaxResult list(SysDept dept) {
        List<SysDept> depts = this.deptService.selectDeptList(dept);
        return AjaxResult.success(depts);
    }

    /**
     * 获取排除当前部门的列表。
     */
    @GetMapping({"/list/exclude/{deptId}"})
    @PreAuthorize("@ss.hasPermi('system:dept:list')")
    public AjaxResult excludeChild(@PathVariable(value = "deptId", required = false) Long deptId) {
        List<SysDept> depts = this.deptService.selectDeptList(new SysDept());
        Iterator<SysDept> it = depts.iterator();
        while (it.hasNext()) {
            SysDept d = it.next();
            if (d.getDeptId().intValue() == deptId.longValue() || ArrayUtil.contains(d.getAncestors().split(","), deptId + "")) {
                it.remove();
            }
        }
        return AjaxResult.success(depts);
    }

    /**
     * 获取部门详情。
     */
    @GetMapping({"/{deptId}"})
    @PreAuthorize("@ss.hasPermi('system:dept:query')")
    public AjaxResult getInfo(@PathVariable Long deptId) {
        return AjaxResult.success(this.deptService.selectDeptById(deptId));
    }

    /**
     * 获取部门树选项。
     */
    @GetMapping({"/treeselect"})
    public AjaxResult treeselect(SysDept dept) {
        List<SysDept> depts = this.deptService.selectDeptList(dept);
        return AjaxResult.success(this.deptService.buildDeptTreeSelect(depts));
    }

    /**
     * 获取角色部门树选项。
     */
    @GetMapping({"/roleDeptTreeselect/{roleId}"})
    public AjaxResult roleDeptTreeselect(@PathVariable("roleId") Long roleId) {
        List<SysDept> depts = this.deptService.selectDeptList(new SysDept());
        Map<String, Object> ajax = new HashMap<>();
        ajax.put("checkedKeys", this.deptService.selectDeptListByRoleId(roleId));
        ajax.put("depts", this.deptService.buildDeptTreeSelect(depts));
        return AjaxResult.success(ajax);
    }

    /**
     * 新增部门。
     */
    @PostMapping
    @PreAuthorize("@ss.hasPermi('system:dept:add')")
    @Log(title = "部门管理", businessType = BusinessType.INSERT)
    public AjaxResult add(@Validated @RequestBody SysDept dept) {
        if ("1".equals(this.deptService.checkDeptNameUnique(dept))) {
            return AjaxResult.error("新增部门'" + dept.getDeptName() + "'失败，部门名称已存在");
        }
        dept.setCreateBy(SecurityUtils.getUsername());
        return toAjax(this.deptService.insertDept(dept));
    }

    /**
     * 修改部门。
     */
    @PutMapping
    @PreAuthorize("@ss.hasPermi('system:dept:edit')")
    @Log(title = "部门管理", businessType = BusinessType.UPDATE)
    public AjaxResult edit(@Validated @RequestBody SysDept dept) {
        if ("1".equals(this.deptService.checkDeptNameUnique(dept))) {
            return AjaxResult.error("修改部门'" + dept.getDeptName() + "'失败，部门名称已存在");
        }
        if (dept.getParentId().equals(dept.getDeptId())) {
            return AjaxResult.error("修改部门'" + dept.getDeptName() + "'失败，上级部门不能是自己");
        }
        if (StrUtil.equals("1", dept.getStatus()) && this.deptService.selectNormalChildrenDeptById(dept.getDeptId()) > 0) {
            return AjaxResult.error("该部门包含未停用的子部门！");
        }
        dept.setUpdateBy(SecurityUtils.getUsername());
        return toAjax(this.deptService.updateDept(dept));
    }

    /**
     * 删除部门。
     */
    @DeleteMapping({"/{deptId}"})
    @PreAuthorize("@ss.hasPermi('system:dept:remove')")
    @Log(title = "部门管理", businessType = BusinessType.DELETE)
    public AjaxResult remove(@PathVariable Long deptId) {
        if (this.deptService.hasChildByDeptId(deptId)) {
            return AjaxResult.error("存在下级部门,不允许删除");
        }
        if (this.deptService.checkDeptExistUser(deptId)) {
            return AjaxResult.error("部门存在用户,不允许删除");
        }
        return toAjax(this.deptService.deleteDeptById(deptId));
    }
}
