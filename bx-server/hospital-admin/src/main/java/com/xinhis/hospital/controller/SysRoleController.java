package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.lang.Validator;
import com.xinhis.hospital.annotation.Log;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.enums.BusinessType;
import com.xinhis.hospital.model.LoginUser;
import com.xinhis.hospital.model.SysRole;
import com.xinhis.hospital.service.SysPermissionService;
import com.xinhis.hospital.service.SysRoleService;
import com.xinhis.hospital.service.SysUserService;
import com.xinhis.hospital.service.TokenService;
import com.xinhis.hospital.utils.ExcelUtil;
import com.xinhis.hospital.utils.SecurityUtils;
import com.xinhis.hospital.utils.ServletUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 角色管理控制器。
 */
@RequestMapping({"/system/role"})
@RestController
@RequiredArgsConstructor
public class SysRoleController extends BaseController {

    private final SysRoleService roleService;

    private final TokenService tokenService;

    private final SysPermissionService permissionService;

    private final SysUserService userService;

    /**
     * 获取角色列表。
     */
    @GetMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('system:role:list')")
    public TableDataInfo list(SysRole role) {
        return this.roleService.selectPageRoleList(role);
    }

    /**
     * 导出角色数据。
     */
    @GetMapping({"/export"})
    @Log(title = "角色管理", businessType = BusinessType.EXPORT)
    @PreAuthorize("@ss.hasPermi('system:role:export')")
    public AjaxResult export(SysRole role) {
        List<SysRole> list = this.roleService.selectRoleList(role);
        ExcelUtil<SysRole> util = new ExcelUtil<>(SysRole.class);
        return util.exportExcel(list, "角色数据");
    }

    /**
     * 获取角色详情。
     */
    @GetMapping({"/{roleId}"})
    @PreAuthorize("@ss.hasPermi('system:role:query')")
    public AjaxResult getInfo(@PathVariable Long roleId) {
        return AjaxResult.success(this.roleService.selectRoleById(roleId));
    }

    /**
     * 新增角色。
     */
    @PostMapping
    @PreAuthorize("@ss.hasPermi('system:role:add')")
    @Log(title = "角色管理", businessType = BusinessType.INSERT)
    public AjaxResult add(@Validated @RequestBody SysRole role) {
        if ("1".equals(this.roleService.checkRoleNameUnique(role))) {
            return AjaxResult.error("新增角色'" + role.getRoleName() + "'失败，角色名称已存在");
        }
        if ("1".equals(this.roleService.checkRoleKeyUnique(role))) {
            return AjaxResult.error("新增角色'" + role.getRoleName() + "'失败，角色权限已存在");
        }
        role.setCreateBy(SecurityUtils.getUsername());
        return toAjax(this.roleService.insertRole(role));
    }

    /**
     * 修改角色。
     */
    @PutMapping
    @PreAuthorize("@ss.hasPermi('system:role:edit')")
    @Log(title = "角色管理", businessType = BusinessType.UPDATE)
    public AjaxResult edit(@Validated @RequestBody SysRole role) {
        this.roleService.checkRoleAllowed(role);
        if ("1".equals(this.roleService.checkRoleNameUnique(role))) {
            return AjaxResult.error("修改角色'" + role.getRoleName() + "'失败，角色名称已存在");
        }
        if ("1".equals(this.roleService.checkRoleKeyUnique(role))) {
            return AjaxResult.error("修改角色'" + role.getRoleName() + "'失败，角色权限已存在");
        }
        role.setUpdateBy(SecurityUtils.getUsername());
        if (this.roleService.updateRole(role) > 0) {
            LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
            if (Validator.isNotNull(loginUser.getUser()) && !loginUser.getUser().isAdmin()) {
                loginUser.setPermissions(this.permissionService.getMenuPermission(loginUser.getUser()));
                loginUser.setUser(this.userService.selectUserByUserName(loginUser.getUser().getUserName()));
                this.tokenService.setLoginUser(loginUser);
            }
            return AjaxResult.success();
        }
        return AjaxResult.error("修改角色'" + role.getRoleName() + "'失败，请联系管理员");
    }

    /**
     * 修改角色数据权限。
     */
    @PutMapping({"/dataScope"})
    @PreAuthorize("@ss.hasPermi('system:role:edit')")
    @Log(title = "角色管理", businessType = BusinessType.UPDATE)
    public AjaxResult dataScope(@RequestBody SysRole role) {
        this.roleService.checkRoleAllowed(role);
        return toAjax(this.roleService.authDataScope(role));
    }

    /**
     * 修改角色状态。
     */
    @PutMapping({"/changeStatus"})
    @PreAuthorize("@ss.hasPermi('system:role:edit')")
    @Log(title = "角色管理", businessType = BusinessType.UPDATE)
    public AjaxResult changeStatus(@RequestBody SysRole role) {
        this.roleService.checkRoleAllowed(role);
        role.setUpdateBy(SecurityUtils.getUsername());
        return toAjax(this.roleService.updateRoleStatus(role));
    }

    /**
     * 删除角色。
     */
    @DeleteMapping({"/{roleIds}"})
    @PreAuthorize("@ss.hasPermi('system:role:remove')")
    @Log(title = "角色管理", businessType = BusinessType.DELETE)
    public AjaxResult remove(@PathVariable Long[] roleIds) {
        return toAjax(this.roleService.deleteRoleByIds(roleIds));
    }

    /**
     * 获取角色下拉选项。
     */
    @GetMapping({"/optionselect"})
    @PreAuthorize("@ss.hasPermi('system:role:query')")
    public AjaxResult optionselect() {
        return AjaxResult.success(this.roleService.selectRoleAll());
    }
}
