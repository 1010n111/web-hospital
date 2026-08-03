package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import ch.qos.logback.classic.ClassicConstants;
import cn.hutool.core.util.StrUtil;
import com.hospital.server.annotation.Log;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.base.BaseController;
import com.hospital.server.config.FileConfig;
import com.hospital.server.enums.BusinessType;
import com.hospital.server.model.LoginUser;
import com.hospital.server.model.SysUser;
import com.hospital.server.service.SysUserService;
import com.hospital.server.service.TokenService;
import com.hospital.server.utils.FileUploadUtils;
import com.hospital.server.utils.SecurityUtils;
import com.hospital.server.utils.ServletUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

/**
 * 个人中心控制器。
 */
@RequestMapping({"/system/user/profile"})
@RestController
@RequiredArgsConstructor
public class SysProfileController extends BaseController {

    private final SysUserService userService;

    private final TokenService tokenService;

    /**
     * 获取个人资料。
     */
    @GetMapping
    public AjaxResult profile() {
        LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
        Object user = loginUser.getUser();
        Map<String, Object> ajax = new HashMap<>();
        ajax.put(ClassicConstants.USER_MDC_KEY, user);
        ajax.put("roleGroup", this.userService.selectUserRoleGroup(loginUser.getUsername()));
        ajax.put("postGroup", this.userService.selectUserPostGroup(loginUser.getUsername()));
        return AjaxResult.success(ajax);
    }

    /**
     * 修改个人信息。
     */
    @PutMapping
    @Log(title = "个人信息", businessType = BusinessType.UPDATE)
    public AjaxResult updateProfile(@RequestBody SysUser user) {
        if (StrUtil.isNotEmpty(user.getPhonenumber()) && "1".equals(this.userService.checkPhoneUnique(user))) {
            return AjaxResult.error("修改用户'" + user.getUserName() + "'失败，手机号码已存在");
        }
        if (StrUtil.isNotEmpty(user.getEmail()) && "1".equals(this.userService.checkEmailUnique(user))) {
            return AjaxResult.error("修改用户'" + user.getUserName() + "'失败，邮箱账号已存在");
        }
        if (this.userService.updateUserProfile(user) > 0) {
            LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
            loginUser.getUser().setNickName(user.getNickName());
            loginUser.getUser().setPhonenumber(user.getPhonenumber());
            loginUser.getUser().setEmail(user.getEmail());
            loginUser.getUser().setSex(user.getSex());
            this.tokenService.setLoginUser(loginUser);
            return AjaxResult.success();
        }
        return AjaxResult.error("修改个人信息异常，请联系管理员");
    }

    /**
     * 修改登录密码。
     */
    @PutMapping({"/updatePwd"})
    @Log(title = "个人信息", businessType = BusinessType.UPDATE)
    public AjaxResult updatePwd(String oldPassword, String newPassword) {
        LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
        String userName = loginUser.getUsername();
        String password = loginUser.getPassword();
        if (!SecurityUtils.matchesPassword(oldPassword, password)) {
            return AjaxResult.error("修改密码失败，旧密码错误");
        }
        if (SecurityUtils.matchesPassword(newPassword, password)) {
            return AjaxResult.error("新密码不能与旧密码相同");
        }
        if (this.userService.resetUserPwd(userName, SecurityUtils.encryptPassword(newPassword)) > 0) {
            loginUser.getUser().setPassword(SecurityUtils.encryptPassword(newPassword));
            this.tokenService.setLoginUser(loginUser);
            return AjaxResult.success();
        }
        return AjaxResult.error("修改密码异常，请联系管理员");
    }

    /**
     * 上传头像。
     */
    @PostMapping({"/avatar"})
    @Log(title = "用户头像", businessType = BusinessType.UPDATE)
    public AjaxResult avatar(@RequestParam("avatarfile") MultipartFile file) throws IOException {
        if (!file.isEmpty()) {
            LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
            String avatar = FileUploadUtils.upload(FileConfig.getUploadPath(), file);
            if (this.userService.updateUserAvatar(loginUser.getUsername(), avatar)) {
                Map<String, Object> ajax = new HashMap<>();
                ajax.put("imgUrl", avatar);
                loginUser.getUser().setAvatar(avatar);
                this.tokenService.setLoginUser(loginUser);
                return AjaxResult.success(ajax);
            }
        }
        return AjaxResult.error("上传图片异常，请联系管理员");
    }
}
