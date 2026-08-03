package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.util.StrUtil;
import com.xinhis.hospital.annotation.Log;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.constant.Constants;
import com.xinhis.hospital.enums.BusinessType;
import com.xinhis.hospital.model.LoginUser;
import com.xinhis.hospital.model.SysMenu;
import com.xinhis.hospital.service.SysMenuService;
import com.xinhis.hospital.service.TokenService;
import com.xinhis.hospital.utils.SecurityUtils;
import com.xinhis.hospital.utils.ServletUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 菜单管理控制器。
 */
@RequestMapping({"/system/menu"})
@RestController
@RequiredArgsConstructor
public class SysMenuController extends BaseController {

    private final SysMenuService menuService;

    private final TokenService tokenService;

    /**
     * 获取菜单列表。
     */
    @GetMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('system:menu:list')")
    public AjaxResult list(SysMenu menu) {
        LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
        Long userId = loginUser.getUser().getUserId();
        List<SysMenu> menus = this.menuService.selectMenuList(menu, userId);
        return AjaxResult.success(menus);
    }

    /**
     * 获取菜单详情。
     */
    @GetMapping({"/{menuId}"})
    @PreAuthorize("@ss.hasPermi('system:menu:query')")
    public AjaxResult getInfo(@PathVariable Long menuId) {
        return AjaxResult.success(this.menuService.selectMenuById(menuId));
    }

    /**
     * 获取菜单树选项。
     */
    @GetMapping({"/treeselect"})
    public AjaxResult treeselect(SysMenu menu) {
        LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
        Long userId = loginUser.getUser().getUserId();
        List<SysMenu> menus = this.menuService.selectMenuList(menu, userId);
        return AjaxResult.success(this.menuService.buildMenuTreeSelect(menus));
    }

    /**
     * 获取角色菜单树选项。
     */
    @GetMapping({"/roleMenuTreeselect/{roleId}"})
    public AjaxResult roleMenuTreeselect(@PathVariable("roleId") Long roleId) {
        LoginUser loginUser = this.tokenService.getLoginUser(ServletUtils.getRequest());
        List<SysMenu> menus = this.menuService.selectMenuList(loginUser.getUser().getUserId());
        Map<String, Object> ajax = new HashMap<>();
        ajax.put("checkedKeys", this.menuService.selectMenuListByRoleId(roleId));
        ajax.put("menus", this.menuService.buildMenuTreeSelect(menus));
        return AjaxResult.success(ajax);
    }

    /**
     * 新增菜单。
     */
    @PostMapping
    @PreAuthorize("@ss.hasPermi('system:menu:add')")
    @Log(title = "菜单管理", businessType = BusinessType.INSERT)
    public AjaxResult add(@Validated @RequestBody SysMenu menu) {
        if ("1".equals(this.menuService.checkMenuNameUnique(menu))) {
            return AjaxResult.error("新增菜单'" + menu.getMenuName() + "'失败，菜单名称已存在");
        }
        if ("0".equals(menu.getIsFrame()) && !StrUtil.startWithAny(menu.getPath(), Constants.HTTP, Constants.HTTPS)) {
            return AjaxResult.error("新增菜单'" + menu.getMenuName() + "'失败，地址必须以http(s)://开头");
        }
        menu.setCreateBy(SecurityUtils.getUsername());
        return toAjax(this.menuService.insertMenu(menu));
    }

    /**
     * 修改菜单。
     */
    @PutMapping
    @PreAuthorize("@ss.hasPermi('system:menu:edit')")
    @Log(title = "菜单管理", businessType = BusinessType.UPDATE)
    public AjaxResult edit(@Validated @RequestBody SysMenu menu) {
        if ("1".equals(this.menuService.checkMenuNameUnique(menu))) {
            return AjaxResult.error("修改菜单'" + menu.getMenuName() + "'失败，菜单名称已存在");
        }
        if ("0".equals(menu.getIsFrame()) && !StrUtil.startWithAny(menu.getPath(), Constants.HTTP, Constants.HTTPS)) {
            return AjaxResult.error("修改菜单'" + menu.getMenuName() + "'失败，地址必须以http(s)://开头");
        }
        if (menu.getMenuId().equals(menu.getParentId())) {
            return AjaxResult.error("修改菜单'" + menu.getMenuName() + "'失败，上级菜单不能选择自己");
        }
        menu.setUpdateBy(SecurityUtils.getUsername());
        return toAjax(this.menuService.updateMenu(menu));
    }

    /**
     * 删除菜单。
     */
    @DeleteMapping({"/{menuId}"})
    @PreAuthorize("@ss.hasPermi('system:menu:remove')")
    @Log(title = "菜单管理", businessType = BusinessType.DELETE)
    public AjaxResult remove(@PathVariable("menuId") Long menuId) {
        if (this.menuService.hasChildByMenuId(menuId)) {
            return AjaxResult.error("存在子菜单,不允许删除");
        }
        if (this.menuService.checkMenuExistRole(menuId)) {
            return AjaxResult.error("菜单已分配,不允许删除");
        }
        return toAjax(this.menuService.deleteMenuById(menuId));
    }
}
