package com.xinhis.hospital.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.xinhis.hospital.model.SysRole;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 系统角色数据持久层接口。
 */
public interface SysRoleMapper extends BaseMapper<SysRole> {
    /**
     * 分页查询角色列表。
     */
    Page<SysRole> selectPageRoleList(@Param("page") Page<SysRole> page, @Param("role") SysRole role);

    /**
     * 查询角色列表。
     */
    List<SysRole> selectRoleList(SysRole role);

    /**
     * 查询用户角色权限列表。
     */
    List<SysRole> selectRolePermissionByUserId(Long userId);

    /**
     * 查询用户关联的角色ID列表。
     */
    List<Integer> selectRoleListByUserId(Long userId);

    /**
     * 根据用户名查询角色列表。
     */
    List<SysRole> selectRolesByUserName(String userName);
}
