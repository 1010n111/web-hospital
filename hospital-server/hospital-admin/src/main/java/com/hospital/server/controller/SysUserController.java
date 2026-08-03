package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import ch.qos.logback.classic.ClassicConstants;
import cn.hutool.core.lang.Validator;
import com.hospital.server.annotation.Log;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.enums.BusinessType;
import com.hospital.server.model.LoginUser;
import com.hospital.server.model.SysRole;
import com.hospital.server.model.SysUser;
import com.hospital.server.service.SysRoleService;
import com.hospital.server.service.SysUserService;
import com.hospital.server.service.TokenService;
import com.hospital.server.utils.ExcelUtil;
import com.hospital.server.utils.SecurityUtils;
import com.hospital.server.utils.ServletUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 用户管理控制器。
 */
@RequestMapping({"/system/user"})
@RestController
@RequiredArgsConstructor
public class SysUserController extends BaseController {

    private final SysUserService userService;

    private final SysRoleService roleService;

    private final TokenService tokenService;

    /**
     * 获取用户列表。
     */
    @GetMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('system:user:list')")
    public TableDataInfo list(SysUser user) {
        return this.userService.selectPageUserList(user);
    }

    /**
     * 导出用户数据。
     */
    @GetMapping({"/export"})
    @Log(title = "用户管理", businessType = BusinessType.EXPORT)
    @PreAuthorize("@ss.hasPermi('system:user:export')")
    public AjaxResult export(SysUser user) {
        List<SysUser> list = this.userService.selectUserList(user);
        ExcelUtil<SysUser> util = new ExcelUtil<>(SysUser.class);
        return util.exportExcel(list, "用户数据");
    }

    /**
     * 导入用户数据。
     */
    @PostMapping({"/importData"})
    @Log(title = "用户管理", businessType = BusinessType.IMPORT)
    @PreAuthorize("@ss.hasPermi('system:user:import')")
    public AjaxResult importData(MultipartFile file, boolean updateSupport) throws Exception {
        ExcelUtil<SysUser> util = new ExcelUtil<>(SysUser.class);
        util.importExcel(file.getInputStream());
        LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
        loginUser.getUsername();
        return AjaxResult.success("");
    }

    /**
     * 下载用户导入模板。
     */
    @GetMapping({"/importTemplate"})
    public AjaxResult importTemplate() {
        ExcelUtil<SysUser> util = new ExcelUtil<>(SysUser.class);
        return util.importTemplateExcel("用户数据");
    }

    /**
     * 获取用户详情。
     */
    @GetMapping({"/", "/{userId}"})
    @PreAuthorize("@ss.hasPermi('system:user:query')")
    public AjaxResult getInfo(@PathVariable(value = "userId", required = false) Long userId) {
        Map<String, Object> ajax = new HashMap<>();
        List<SysRole> roles = this.roleService.selectRoleAll();
        ajax.put("roles", SysUser.isAdmin(userId) ? roles : roles.stream().filter(r -> {
            return !r.isAdmin();
        }).collect(Collectors.toList()));
        if (Validator.isNotNull(userId)) {
            ajax.put(ClassicConstants.USER_MDC_KEY, this.userService.selectUserById(userId));
            ajax.put("roleIds", this.roleService.selectRoleListByUserId(userId));
        }
        return AjaxResult.success(ajax);
    }

    /**
     * 新增用户。
     */
    @PostMapping
    @PreAuthorize("@ss.hasPermi('system:user:add')")
    @Log(title = "用户管理", businessType = BusinessType.INSERT)
    public AjaxResult add(@Validated @RequestBody SysUser user) {
        if ("1".equals(this.userService.checkUserNameUnique(user.getUserName()))) {
            return AjaxResult.error("新增用户'" + user.getUserName() + "'失败，登录账号已存在");
        }
        if (Validator.isNotEmpty(user.getPhonenumber()) && "1".equals(this.userService.checkPhoneUnique(user))) {
            return AjaxResult.error("新增用户'" + user.getUserName() + "'失败，手机号码已存在");
        }
        if (Validator.isNotEmpty(user.getEmail()) && "1".equals(this.userService.checkEmailUnique(user))) {
            return AjaxResult.error("新增用户'" + user.getUserName() + "'失败，邮箱账号已存在");
        }
        user.setCreateBy(SecurityUtils.getUsername());
        user.setPassword(SecurityUtils.encryptPassword(user.getPassword()));
        return toAjax(this.userService.insertUser(user));
    }

    /**
     * 修改用户。
     */
    @PutMapping
    @PreAuthorize("@ss.hasPermi('system:user:edit')")
    @Log(title = "用户管理", businessType = BusinessType.UPDATE)
    public AjaxResult edit(@Validated @RequestBody SysUser user) {
        this.userService.checkUserAllowed(user);
        if (Validator.isNotEmpty(user.getPhonenumber()) && "1".equals(this.userService.checkPhoneUnique(user))) {
            return AjaxResult.error("修改用户'" + user.getUserName() + "'失败，手机号码已存在");
        }
        if (Validator.isNotEmpty(user.getEmail()) && "1".equals(this.userService.checkEmailUnique(user))) {
            return AjaxResult.error("修改用户'" + user.getUserName() + "'失败，邮箱账号已存在");
        }
        user.setUpdateBy(SecurityUtils.getUsername());
        return toAjax(this.userService.updateUser(user));
    }

    /**
     * 删除用户。
     */
    @DeleteMapping({"/{userIds}"})
    @PreAuthorize("@ss.hasPermi('system:user:remove')")
    @Log(title = "用户管理", businessType = BusinessType.DELETE)
    public AjaxResult remove(@PathVariable Long[] userIds) {
        return toAjax(this.userService.deleteUserByIds(userIds));
    }

    /**
     * 重置用户密码。
     */
    @PutMapping({"/resetPwd"})
    @PreAuthorize("@ss.hasPermi('system:user:resetPwd')")
    @Log(title = "用户管理", businessType = BusinessType.UPDATE)
    public AjaxResult resetPwd(@RequestBody SysUser user) {
        this.userService.checkUserAllowed(user);
        user.setPassword(SecurityUtils.encryptPassword(user.getPassword()));
        user.setUpdateBy(SecurityUtils.getUsername());
        return toAjax(this.userService.resetPwd(user));
    }

    /**
     * 修改用户状态。
     */
    @PutMapping({"/changeStatus"})
    @PreAuthorize("@ss.hasPermi('system:user:edit')")
    @Log(title = "用户管理", businessType = BusinessType.UPDATE)
    public AjaxResult changeStatus(@RequestBody SysUser user) {
        this.userService.checkUserAllowed(user);
        user.setUpdateBy(SecurityUtils.getUsername());
        return toAjax(this.userService.updateUserStatus(user));
    }
}
