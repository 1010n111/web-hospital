package com.hospital.server.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.hospital.server.model.ScheduleReplace;
import org.apache.ibatis.annotations.Param;

import java.util.Map;

/**
 * 排班替班信息数据持久层接口。
 */
public interface ScheduleReplaceMapper extends BaseMapper<ScheduleReplace> {
    /**
     * 分页查询排班替班信息。
     */
    Page<Map<String, Object>> getScheduleReplacePageInfo(Page<Object> page, @Param("deptId") Integer deptId, @Param("doctorName") String doctorName);
}
