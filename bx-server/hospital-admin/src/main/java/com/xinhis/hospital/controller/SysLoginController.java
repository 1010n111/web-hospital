package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import ch.qos.logback.classic.ClassicConstants;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.constant.Constants;
import com.xinhis.hospital.model.LoginBody;
import com.xinhis.hospital.model.LoginUser;
import com.xinhis.hospital.model.SysMenu;
import com.xinhis.hospital.model.SysUser;
import com.xinhis.hospital.service.SysLoginService;
import com.xinhis.hospital.service.SysMenuService;
import com.xinhis.hospital.service.SysPermissionService;
import com.xinhis.hospital.service.TokenService;
import com.xinhis.hospital.utils.ServletUtils;
import org.springframework.security.web.authentication.ui.DefaultLoginPageGeneratingFilter;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 登录认证控制器。
 */
@RestController
@RequiredArgsConstructor
public class SysLoginController {

    private final SysLoginService loginService;

    private final SysMenuService menuService;

    private final SysPermissionService permissionService;

    private final TokenService tokenService;

    /**
     * 用户登录。
     */
    @PostMapping({DefaultLoginPageGeneratingFilter.DEFAULT_LOGIN_PAGE_URL})
    public AjaxResult login(@RequestBody LoginBody loginBody) {
        Map<String, Object> ajax = new HashMap<>();
        String token = this.loginService.login(loginBody.getUsername(), loginBody.getPassword(), loginBody.getCode(), loginBody.getUuid());
        ajax.put(Constants.TOKEN, token);
        return AjaxResult.success(ajax);
    }

    /**
     * 获取登录用户信息。
     */
    @GetMapping({"getInfo"})
    public AjaxResult getInfo() {
        LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
        SysUser user = loginUser.getUser();
        Object roles = this.permissionService.getRolePermission(user);
        Object permissions = this.permissionService.getMenuPermission(user);
        Map<String, Object> ajax = new HashMap<>();
        ajax.put(ClassicConstants.USER_MDC_KEY, user);
        ajax.put("roles", roles);
        ajax.put("permissions", permissions);
        return AjaxResult.success(ajax);
    }

    /**
     * 获取路由菜单。
     */
    @GetMapping({"getRouters"})
    public AjaxResult getRouters() {
        LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
        SysUser user = loginUser.getUser();
        List<SysMenu> menus = this.menuService.selectMenuTreeByUserId(user.getUserId());
        return AjaxResult.success(this.menuService.buildMenus(menus));
    }
}
