package com.hospital.server.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.hospital.server.model.SysDept;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 系统部门数据持久层接口。
 */
public interface SysDeptMapper extends BaseMapper<SysDept> {
    /**
     * 查询部门列表。
     */
    List<SysDept> selectDeptList(SysDept dept);

    /**
     * 查询角色可见的部门ID列表。
     */
    List<Integer> selectDeptListByRoleId(@Param("roleId") Long roleId, @Param("deptCheckStrictly") boolean deptCheckStrictly);
}
