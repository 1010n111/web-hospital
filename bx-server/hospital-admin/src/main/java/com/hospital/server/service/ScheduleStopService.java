package com.hospital.server.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.mapper.ScheduleStopMapper;
import com.hospital.server.model.ScheduleStop;
import com.hospital.server.utils.PageUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

/**
 * 停排班服务，负责停诊/停排班记录的分页查询。
 */
@Service
public class ScheduleStopService extends ServiceImpl<ScheduleStopMapper, ScheduleStop> {
    private static final Logger log = LoggerFactory.getLogger(ScheduleStopService.class);

    /**
     * 查询停排班分页信息。
     *
     * @param deptId 科室编号
     * @param doctorName 医生姓名（仅用于筛选，不记录原值到日志）
     * @return 分页表格数据
     */
    public TableDataInfo getScheduleStopPageInfo(Integer deptId, String doctorName) {
        Page<Object> page = PageUtils.buildPage();
        log.debug("查询停排班分页信息，deptId={}, doctorNameProvided={}", deptId, doctorName != null && !doctorName.isEmpty());
        return PageUtils.buildDataInfo(this.baseMapper.getScheduleStopPageInfo(page, deptId, doctorName));
    }
}
