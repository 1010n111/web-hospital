package com.xinhis.hospital.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.xinhis.hospital.model.Department;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 科室信息数据持久层接口。
 */
public interface DepartmentMapper extends BaseMapper<Department> {
    /**
     * 查询包含子科室的ID列表。
     */
    List<Integer> selectHasChildrenDepartmentIds(@Param("ids") List<Integer> ids);

    /**
     * 根据 HIS 科室ID查询科室。
     */
    Department selectByHisDeptId(@Param("hisDeptId") String hisDeptId);

    /**
     * 查询专科科室列表。
     */
    List<Department> selectBySpecial();

    /**
     * 统计专科科室数量。
     */
    int countBySpecial();
}
