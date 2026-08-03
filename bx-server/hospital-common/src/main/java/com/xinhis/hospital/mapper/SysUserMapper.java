package com.xinhis.hospital.mapper;

import ch.qos.logback.classic.ClassicConstants;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.xinhis.hospital.model.SysUser;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 系统用户数据持久层接口。
 */
public interface SysUserMapper extends BaseMapper<SysUser> {
    /**
     * 分页查询系统用户列表。
     */
    Page<SysUser> selectPageUserList(@Param("page") Page<SysUser> page, @Param(ClassicConstants.USER_MDC_KEY) SysUser user);

    /**
     * 查询系统用户列表。
     */
    List<SysUser> selectUserList(SysUser sysUser);

    /**
     * 根据用户名查询系统用户。
     */
    SysUser selectUserByUserName(String userName);

    /**
     * 根据用户ID查询系统用户。
     */
    SysUser selectUserById(Long userId);
}
