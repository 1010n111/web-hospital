package com.hospital.server.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.hospital.server.model.ScheduleStop;
import org.apache.ibatis.annotations.Param;

import java.util.Map;

/**
 * 停诊信息数据持久层接口。
 */
public interface ScheduleStopMapper extends BaseMapper<ScheduleStop> {
    /**
     * 分页查询停诊信息。
     */
    Page<Map<String, Object>> getScheduleStopPageInfo(Page page, @Param("deptId") Integer deptId, @Param("doctorName") String doctorName);
}
