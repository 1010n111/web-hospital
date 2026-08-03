package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import ch.qos.logback.classic.ClassicConstants;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.constant.Constants;
import com.hospital.server.model.LoginBody;
import com.hospital.server.model.LoginUser;
import com.hospital.server.model.SysMenu;
import com.hospital.server.model.SysUser;
import com.hospital.server.service.SysLoginService;
import com.hospital.server.service.SysMenuService;
import com.hospital.server.service.SysPermissionService;
import com.hospital.server.service.TokenService;
import com.hospital.server.utils.ServletUtils;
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
