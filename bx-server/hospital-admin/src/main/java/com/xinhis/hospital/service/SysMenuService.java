package com.xinhis.hospital.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.lang.Validator;
import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.constant.UserConstants;
import com.xinhis.hospital.domain.MetaVo;
import com.xinhis.hospital.domain.RouterVo;
import com.xinhis.hospital.domain.TreeSelect;
import com.xinhis.hospital.mapper.SysMenuMapper;
import com.xinhis.hospital.mapper.SysRoleMapper;
import com.xinhis.hospital.mapper.SysRoleMenuMapper;
import com.xinhis.hospital.model.SysMenu;
import com.xinhis.hospital.model.SysRole;
import com.xinhis.hospital.model.SysUser;
import com.xinhis.hospital.utils.SecurityUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

/**
 * 系统菜单服务，负责菜单树、路由构造、权限标识查询和菜单维护。
 */
@Service
@RequiredArgsConstructor
public class SysMenuService extends ServiceImpl<SysMenuMapper, SysMenu> {
    public static final String PREMISSION_STRING = "perms[\"{0}\"]";
    private static final Logger log = LoggerFactory.getLogger(SysMenuService.class);

    private final SysRoleMapper roleMapper;

    private final SysRoleMenuMapper roleMenuMapper;

    public List<SysMenu> selectMenuList(Long userId) {
        return selectMenuList(new SysMenu(), userId);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public List<SysMenu> selectMenuList(SysMenu menu, Long userId) {
        List<SysMenu> menuList;
        if (SysUser.isAdmin(userId)) {
            menuList = list(new LambdaQueryWrapper<SysMenu>().like(StrUtil.isNotBlank(menu.getMenuName()), SysMenu::getMenuName, menu.getMenuName()).eq(StrUtil.isNotBlank(menu.getVisible()), SysMenu::getVisible, menu.getVisible()).eq(StrUtil.isNotBlank(menu.getStatus()), SysMenu::getStatus, menu.getStatus()).orderByAsc(SysMenu::getParentId).orderByAsc(SysMenu::getOrderNum));
        } else {
            menu.getParams().put("userId", userId);
            menuList = this.baseMapper.selectMenuListByUserId(menu);
        }
        return menuList;
    }

    public Set<String> selectMenuPermsByUserId(Long userId) {
        List<String> perms = this.baseMapper.selectMenuPermsByUserId(userId);
        Set<String> permsSet = new HashSet<>();
        for (String perm : perms) {
            if (Validator.isNotEmpty(perm)) {
                permsSet.addAll(Arrays.asList(perm.trim().split(",")));
            }
        }
        return permsSet;
    }

    public List<SysMenu> selectMenuTreeByUserId(Long userId) {
        List<SysMenu> menus;
        if (SecurityUtils.isAdmin(userId)) {
            menus = this.baseMapper.selectMenuTreeAll();
        } else {
            menus = this.baseMapper.selectMenuTreeByUserId(userId);
        }
        return getChildPerms(menus, 0);
    }

    public List<Integer> selectMenuListByRoleId(Long roleId) {
        SysRole role = this.roleMapper.selectById(roleId);
        return this.baseMapper.selectMenuListByRoleId(roleId, role.isMenuCheckStrictly());
    }

    /**
     * 将后台菜单树转换为前端路由结构，兼容目录、菜单和内链菜单形态。
     */
    public List<RouterVo> buildMenus(List<SysMenu> menus) {
        List<RouterVo> routers = new LinkedList<>();
        for (SysMenu menu : menus) {
            RouterVo router = new RouterVo();
            router.setHidden("1".equals(menu.getVisible()));
            router.setName(getRouteName(menu));
            router.setPath(getRouterPath(menu));
            router.setComponent(getComponent(menu));
            router.setMeta(new MetaVo(menu.getMenuName(), menu.getIcon(), StrUtil.equals("1", menu.getIsCache())));
            List<SysMenu> cMenus = menu.getChildren();
            if (!cMenus.isEmpty() && cMenus.size() > 0 && "M".equals(menu.getMenuType())) {
                router.setAlwaysShow(true);
                router.setRedirect("noRedirect");
                router.setChildren(buildMenus(cMenus));
            } else if (isMenuFrame(menu)) {
                router.setMeta(null);
                List<RouterVo> childrenList = new ArrayList<>();
                RouterVo children = new RouterVo();
                children.setPath(menu.getPath());
                children.setComponent(menu.getComponent());
                children.setName(StrUtil.upperFirst(menu.getPath()));
                children.setMeta(new MetaVo(menu.getMenuName(), menu.getIcon(), StrUtil.equals("1", menu.getIsCache())));
                childrenList.add(children);
                router.setChildren(childrenList);
            }
            routers.add(router);
        }
        return routers;
    }

    /**
     * 根据 parentId 组装菜单树，无法找到根节点时返回原始列表。
     */
    public List<SysMenu> buildMenuTree(List<SysMenu> menus) {
        List<SysMenu> returnList = new ArrayList();
        List<Long> tempList = new ArrayList<>();
        for (SysMenu dept : menus) {
            tempList.add(dept.getMenuId());
        }
        for (SysMenu menu : menus) {
            if (!tempList.contains(menu.getParentId())) {
                recursionFn(menus, menu);
                returnList.add(menu);
            }
        }
        if (returnList.isEmpty()) {
            returnList = menus;
        }
        return returnList;
    }

    public List<TreeSelect> buildMenuTreeSelect(List<SysMenu> menus) {
        List<SysMenu> menuTrees = buildMenuTree(menus);
        return menuTrees.stream().map(TreeSelect::new).collect(Collectors.toList());
    }

    public SysMenu selectMenuById(Long menuId) {
        return getById(menuId);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public boolean hasChildByMenuId(Long menuId) {
        int result = count(new LambdaQueryWrapper<SysMenu>().eq(SysMenu::getParentId, menuId));
        return result > 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public boolean checkMenuExistRole(Long menuId) {
        int result = this.roleMenuMapper.selectCount((Wrapper) new LambdaQueryWrapper<SysMenu>().eq(SysMenu::getMenuId, menuId)).intValue();
        return result > 0;
    }

    public int insertMenu(SysMenu menu) {
        int rows = this.baseMapper.insert(menu);
        log.info("新增菜单，menuId={}，parentId={}，rows={}", menu.getMenuId(), menu.getParentId(), rows);
        return rows;
    }

    public int updateMenu(SysMenu menu) {
        int rows = this.baseMapper.updateById(menu);
        log.info("更新菜单，menuId={}，parentId={}，rows={}", menu.getMenuId(), menu.getParentId(), rows);
        return rows;
    }

    public int deleteMenuById(Long menuId) {
        int rows = this.baseMapper.deleteById(menuId);
        log.info("删除菜单，menuId={}，rows={}", menuId, rows);
        return rows;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public String checkMenuNameUnique(SysMenu menu) {
        Long menuId = Long.valueOf(Validator.isNull(menu.getMenuId()) ? -1L : menu.getMenuId().longValue());
        SysMenu info = getOne(new LambdaQueryWrapper<SysMenu>().eq(SysMenu::getMenuName, menu.getMenuName()).eq(SysMenu::getParentId, menu.getParentId()).last("limit 1"));
        if (Validator.isNotNull(info) && info.getMenuId().longValue() != menuId.longValue()) {
            return "1";
        }
        return "0";
    }

    public String getRouteName(SysMenu menu) {
        String routerName = StrUtil.upperFirst(menu.getPath());
        if (isMenuFrame(menu)) {
            routerName = "";
        }
        return routerName;
    }

    public String getRouterPath(SysMenu menu) {
        String routerPath = menu.getPath();
        if (0 == menu.getParentId().intValue() && "M".equals(menu.getMenuType()) && "1".equals(menu.getIsFrame())) {
            routerPath = "/" + menu.getPath();
        } else if (isMenuFrame(menu)) {
            routerPath = "/";
        }
        return routerPath;
    }

    public String getComponent(SysMenu menu) {
        String component = "Layout";
        if (StrUtil.isNotEmpty(menu.getComponent()) && !isMenuFrame(menu)) {
            component = menu.getComponent();
        } else if (StrUtil.isEmpty(menu.getComponent()) && isParentView(menu)) {
            component = UserConstants.PARENT_VIEW;
        }
        return component;
    }

    public boolean isMenuFrame(SysMenu menu) {
        return menu.getParentId().intValue() == 0 && "C".equals(menu.getMenuType()) && menu.getIsFrame().equals("1");
    }

    public boolean isParentView(SysMenu menu) {
        return menu.getParentId().intValue() != 0 && "M".equals(menu.getMenuType());
    }

    /**
     * 从指定父节点开始递归构造子菜单，用于菜单树和路由树。
     */
    public List<SysMenu> getChildPerms(List<SysMenu> list, int parentId) {
        List<SysMenu> returnList = new ArrayList<>();
        for (SysMenu t : list) {
            if (t.getParentId().longValue() == parentId) {
                recursionFn(list, t);
                returnList.add(t);
            }
        }
        return returnList;
    }

    private void recursionFn(List<SysMenu> list, SysMenu t) {
        List<SysMenu> childList = getChildList(list, t);
        t.setChildren(childList);
        for (SysMenu tChild : childList) {
            if (hasChild(list, tChild)) {
                recursionFn(list, tChild);
            }
        }
    }

    private List<SysMenu> getChildList(List<SysMenu> list, SysMenu t) {
        List<SysMenu> tlist = new ArrayList<>();
        for (SysMenu n : list) {
            if (n.getParentId().longValue() == t.getMenuId().longValue()) {
                tlist.add(n);
            }
        }
        return tlist;
    }

    private boolean hasChild(List<SysMenu> list, SysMenu t) {
        return getChildList(list, t).size() > 0;
    }
}
