package com.hospital.server.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.lang.Validator;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.exception.CustomException;
import com.hospital.server.mapper.SysRoleDeptMapper;
import com.hospital.server.mapper.SysRoleMapper;
import com.hospital.server.mapper.SysRoleMenuMapper;
import com.hospital.server.mapper.SysUserRoleMapper;
import com.hospital.server.model.SysRole;
import com.hospital.server.model.SysRoleDept;
import com.hospital.server.model.SysRoleMenu;
import com.hospital.server.utils.PageUtils;
import com.hospital.server.utils.SpringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;

/**
 * 系统角色服务，负责角色基础资料、菜单授权和数据权限维护。
 */
@Service
@RequiredArgsConstructor
public class SysRoleService extends ServiceImpl<SysRoleMapper, SysRole> {
    private static final Logger log = LoggerFactory.getLogger(SysRoleService.class);

    private final SysRoleMenuMapper roleMenuMapper;

    private final SysUserRoleMapper userRoleMapper;

    private final SysRoleDeptMapper roleDeptMapper;

    public TableDataInfo<SysRole> selectPageRoleList(SysRole role) {
        return PageUtils.buildDataInfo(this.baseMapper.selectPageRoleList(PageUtils.buildPage(), role));
    }

    public List<SysRole> selectRoleList(SysRole role) {
        return this.baseMapper.selectRoleList(role);
    }

    public Set<String> selectRolePermissionByUserId(Long userId) {
        List<SysRole> perms = this.baseMapper.selectRolePermissionByUserId(userId);
        Set<String> permsSet = new HashSet<>();
        for (SysRole perm : perms) {
            if (Validator.isNotNull(perm)) {
                permsSet.addAll(Arrays.asList(perm.getRoleKey().trim().split(",")));
            }
        }
        return permsSet;
    }

    public List<SysRole> selectRoleAll() {
        return SpringUtils.getAopProxy(this).selectRoleList(new SysRole());
    }

    public List<Integer> selectRoleListByUserId(Long userId) {
        return this.baseMapper.selectRoleListByUserId(userId);
    }

    public SysRole selectRoleById(Long roleId) {
        return getById(roleId);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public String checkRoleNameUnique(SysRole role) {
        Long roleId = Long.valueOf(Validator.isNull(role.getRoleId()) ? -1L : role.getRoleId().longValue());
        SysRole info = getOne(new LambdaQueryWrapper<SysRole>().eq(SysRole::getRoleName, role.getRoleName()).last("limit 1"));
        if (Validator.isNotNull(info) && info.getRoleId().longValue() != roleId.longValue()) {
            return "1";
        }
        return "0";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public String checkRoleKeyUnique(SysRole role) {
        Long roleId = Long.valueOf(Validator.isNull(role.getRoleId()) ? -1L : role.getRoleId().longValue());
        SysRole info = getOne(new LambdaQueryWrapper<SysRole>().eq(SysRole::getRoleKey, role.getRoleKey()).last("limit 1"));
        if (Validator.isNotNull(info) && info.getRoleId().longValue() != roleId.longValue()) {
            return "1";
        }
        return "0";
    }

    /**
     * 校验是否允许维护目标角色，超级管理员角色禁止被普通流程修改。
     */
    public void checkRoleAllowed(SysRole role) {
        if (Validator.isNotNull(role.getRoleId()) && role.isAdmin()) {
            throw new CustomException("不允许操作超级管理员角色");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public int countUserRoleByRoleId(Long roleId) {
        return this.userRoleMapper.selectCount((Wrapper) new LambdaQueryWrapper<SysRole>().eq(SysRole::getRoleId, roleId)).intValue();
    }

    @Transactional
    public int insertRole(SysRole role) {
        this.baseMapper.insert(role);
        int rows = insertRoleMenu(role);
        log.info("新增角色并绑定菜单，roleId={}，menuCount={}，rows={}", role.getRoleId(), role.getMenuIds() == null ? 0 : role.getMenuIds().length, rows);
        return rows;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public int updateRole(SysRole role) {
        this.baseMapper.updateById(role);
        this.roleMenuMapper.delete((Wrapper) new LambdaQueryWrapper<SysRole>().eq(SysRole::getRoleId, role.getRoleId()));
        int rows = insertRoleMenu(role);
        log.info("更新角色并重建菜单授权，roleId={}，menuCount={}，rows={}", role.getRoleId(), role.getMenuIds() == null ? 0 : role.getMenuIds().length, rows);
        return rows;
    }

    public int updateRoleStatus(SysRole role) {
        int rows = this.baseMapper.updateById(role);
        log.info("更新角色状态，roleId={}，status={}，rows={}", role.getRoleId(), role.getStatus(), rows);
        return rows;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public int authDataScope(SysRole role) {
        this.baseMapper.updateById(role);
        this.roleDeptMapper.delete((Wrapper) new LambdaQueryWrapper<SysRole>().eq(SysRole::getRoleId, role.getRoleId()));
        int rows = insertRoleDept(role);
        log.info("更新角色数据权限，roleId={}，deptCount={}，rows={}", role.getRoleId(), role.getDeptIds() == null ? 0 : role.getDeptIds().length, rows);
        return rows;
    }

    /**
     * 批量插入角色菜单关联，供新增和更新角色时重建授权关系。
     */
    public int insertRoleMenu(SysRole role) {
        int rows = 1;
        List<SysRoleMenu> list = new ArrayList<>();
        for (Long menuId : role.getMenuIds()) {
            SysRoleMenu rm = new SysRoleMenu();
            rm.setRoleId(role.getRoleId());
            rm.setMenuId(menuId);
            list.add(rm);
        }
        if (list.size() > 0) {
            for (SysRoleMenu sysRoleMenu : list) {
                rows += this.roleMenuMapper.insert(sysRoleMenu);
            }
        }
        return rows;
    }

    /**
     * 批量插入角色部门关联，供数据权限授权使用。
     */
    public int insertRoleDept(SysRole role) {
        int rows = 1;
        List<SysRoleDept> list = new ArrayList<>();
        for (Long deptId : role.getDeptIds()) {
            SysRoleDept rd = new SysRoleDept();
            rd.setRoleId(role.getRoleId());
            rd.setDeptId(deptId);
            list.add(rd);
        }
        if (list.size() > 0) {
            for (SysRoleDept sysRoleDept : list) {
                rows += this.roleDeptMapper.insert(sysRoleDept);
            }
        }
        return rows;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public int deleteRoleById(Long roleId) {
        this.roleMenuMapper.delete((Wrapper) new LambdaQueryWrapper<SysRole>().eq(SysRole::getRoleId, roleId));
        this.roleDeptMapper.delete((Wrapper) new LambdaQueryWrapper<SysRole>().eq(SysRole::getRoleId, roleId));
        int rows = this.baseMapper.deleteById(roleId);
        log.info("删除角色，roleId={}，rows={}", roleId, rows);
        return rows;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public int deleteRoleByIds(Long[] roleIds) {
        for (Long roleId : roleIds) {
            checkRoleAllowed(new SysRole(roleId));
            SysRole role = selectRoleById(roleId);
            if (countUserRoleByRoleId(roleId) > 0) {
                throw new CustomException(String.format("%1$s已分配,不能删除", role.getRoleName()));
            }
        }
        List<Long> ids = Arrays.asList(roleIds);
        this.roleMenuMapper.delete((Wrapper) new LambdaQueryWrapper<SysRole>().in(SysRole::getRoleId, ids));
        this.roleDeptMapper.delete((Wrapper) new LambdaQueryWrapper<SysRole>().in(SysRole::getRoleId, ids));
        int rows = this.baseMapper.deleteBatchIds(ids);
        log.info("批量删除角色，数量={}，rows={}", roleIds == null ? 0 : roleIds.length, rows);
        return rows;
    }
}
