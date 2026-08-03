package com.xinhis.hospital.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.lang.Validator;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.mapper.SysRoleMapper;
import com.xinhis.hospital.mapper.SysUserMapper;
import com.xinhis.hospital.mapper.SysUserRoleMapper;
import com.xinhis.hospital.model.SysRole;
import com.xinhis.hospital.model.SysUser;
import com.xinhis.hospital.model.SysUserRole;
import com.xinhis.hospital.utils.PageUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * 系统用户服务，负责后台用户资料、角色关联和账号状态维护。
 */
@Service
@RequiredArgsConstructor
public class SysUserService extends ServiceImpl<SysUserMapper, SysUser> {
    private static final Logger log = LoggerFactory.getLogger(SysUserService.class);

    private final SysRoleMapper roleMapper;

    private final SysUserRoleMapper userRoleMapper;

    /**
     * 分页查询后台用户，过滤条件由 mapper 统一处理。
     */
    public TableDataInfo<SysUser> selectPageUserList(SysUser user) {
        return PageUtils.buildDataInfo(this.baseMapper.selectPageUserList(PageUtils.buildPage(), user));
    }

    public List<SysUser> selectUserList(SysUser user) {
        return this.baseMapper.selectUserList(user);
    }

    public SysUser selectUserByUserName(String userName) {
        this.baseMapper.getClass().getMethods();
        return this.baseMapper.selectUserByUserName(userName);
    }

    public SysUser selectUserById(Long userId) {
        return this.baseMapper.selectUserById(userId);
    }

    public String selectUserRoleGroup(String userName) {
        List<SysRole> list = this.roleMapper.selectRolesByUserName(userName);
        StringBuffer idsStr = new StringBuffer();
        for (SysRole role : list) {
            idsStr.append(role.getRoleName()).append(",");
        }
        if (Validator.isNotEmpty(idsStr.toString())) {
            return idsStr.substring(0, idsStr.length() - 1);
        }
        return idsStr.toString();
    }

    public String selectUserPostGroup(String userName) {
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public String checkUserNameUnique(String userName) {
        int count = count(new LambdaQueryWrapper<SysUser>().eq(SysUser::getUserName, userName).last("limit 1"));
        if (count > 0) {
            return "1";
        }
        return "0";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public String checkPhoneUnique(SysUser user) {
        Long userId = Long.valueOf(Validator.isNull(user.getUserId()) ? -1L : user.getUserId().longValue());
        SysUser info = getOne(new LambdaQueryWrapper<SysUser>().select(SysUser::getUserId, SysUser::getPhonenumber).eq(SysUser::getPhonenumber, user.getPhonenumber()).last("limit 1"));
        if (Validator.isNotNull(info) && info.getUserId().longValue() != userId.longValue()) {
            return "1";
        }
        return "0";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public String checkEmailUnique(SysUser user) {
        Long userId = Long.valueOf(Validator.isNull(user.getUserId()) ? -1L : user.getUserId().longValue());
        SysUser info = getOne(new LambdaQueryWrapper<SysUser>().select(SysUser::getUserId, SysUser::getEmail).eq(SysUser::getEmail, user.getEmail()).last("limit 1"));
        if (Validator.isNotNull(info) && info.getUserId().longValue() != userId.longValue()) {
            return "1";
        }
        return "0";
    }

    /**
     * 校验是否允许操作目标用户，超级管理员账号禁止被普通维护流程修改。
     */
    public void checkUserAllowed(SysUser user) {
        if (Validator.isNotNull(user.getUserId()) && user.isAdmin()) {
            throw new CustomException("不允许操作超级管理员用户");
        }
    }

    @Transactional
    public int insertUser(SysUser user) {
        int rows = this.baseMapper.insert(user);
        insertUserPost(user);
        insertUserRole(user);
        log.info("新增后台用户，userId={}，roleCount={}", user.getUserId(), user.getRoleIds() == null ? 0 : user.getRoleIds().length);
        return rows;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public int updateUser(SysUser user) {
        Long userId = user.getUserId();
        this.userRoleMapper.delete((Wrapper) new LambdaQueryWrapper<SysUser>().eq(SysUser::getUserId, userId));
        insertUserRole(user);
        int rows = this.baseMapper.updateById(user);
        log.info("更新后台用户资料，userId={}，roleCount={}，rows={}", userId, user.getRoleIds() == null ? 0 : user.getRoleIds().length, rows);
        return rows;
    }

    public int updateUserStatus(SysUser user) {
        int rows = this.baseMapper.updateById(user);
        log.info("更新后台用户状态，userId={}，status={}，rows={}", user.getUserId(), user.getStatus(), rows);
        return rows;
    }

    public int updateUserProfile(SysUser user) {
        return this.baseMapper.updateById(user);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public boolean updateUserAvatar(String userName, String avatar) {
        return this.baseMapper.update(null, new LambdaUpdateWrapper<SysUser>().set(SysUser::getAvatar, avatar).eq(SysUser::getUserName, userName)) > 0;
    }

    public int resetPwd(SysUser user) {
        int rows = this.baseMapper.updateById(user);
        log.info("重置后台用户凭证，userId={}，rows={}", user.getUserId(), rows);
        return rows;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public int resetUserPwd(String userName, String password) {
        int rows = this.baseMapper.update(null, new LambdaUpdateWrapper<SysUser>().set(SysUser::getPassword, password).eq(SysUser::getUserName, userName));
        log.info("重置后台用户凭证完成，rows={}", rows);
        return rows;
    }

    /**
     * 重建用户与角色关联，仅记录关联数量，不记录用户完整资料。
     */
    public void insertUserRole(SysUser user) {
        Long[] roles = user.getRoleIds();
        if (Validator.isNotNull(roles)) {
            List<SysUserRole> list = new ArrayList<>();
            for (Long roleId : roles) {
                SysUserRole ur = new SysUserRole();
                ur.setUserId(user.getUserId());
                ur.setRoleId(roleId);
                list.add(ur);
            }
            if (list.size() > 0) {
                for (SysUserRole sysUserRole : list) {
                    this.userRoleMapper.insert(sysUserRole);
                }
            }
        }
    }

    public void insertUserPost(SysUser user) {
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public int deleteUserById(Long userId) {
        this.userRoleMapper.delete((Wrapper) new LambdaQueryWrapper<SysUser>().eq(SysUser::getUserId, userId));
        int rows = this.baseMapper.deleteById(userId);
        log.info("删除后台用户，userId={}，rows={}", userId, rows);
        return rows;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public int deleteUserByIds(Long[] userIds) {
        for (Long userId : userIds) {
            checkUserAllowed(new SysUser(userId));
        }
        List<Long> ids = Arrays.asList(userIds);
        this.userRoleMapper.delete((Wrapper) new LambdaQueryWrapper<SysUser>().in(SysUser::getUserId, ids));
        int rows = this.baseMapper.deleteBatchIds(ids);
        log.info("批量删除后台用户，数量={}，rows={}", userIds == null ? 0 : userIds.length, rows);
        return rows;
    }
}
