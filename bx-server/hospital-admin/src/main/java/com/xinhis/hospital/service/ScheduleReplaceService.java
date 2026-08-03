package com.xinhis.hospital.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.mapper.ScheduleReplaceMapper;
import com.xinhis.hospital.model.ScheduleReplace;
import com.xinhis.hospital.utils.PageUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

/**
 * 替诊服务，负责替诊记录的分页查询。
 */
@Service
public class ScheduleReplaceService extends ServiceImpl<ScheduleReplaceMapper, ScheduleReplace> {
    private static final Logger log = LoggerFactory.getLogger(ScheduleReplaceService.class);

    /**
     * 查询替诊分页信息。
     *
     * @param deptId 科室编号
     * @param doctorName 医生姓名（仅用于筛选，不记录原值到日志）
     * @return 分页表格数据
     */
    public TableDataInfo getScheduleReplacePageInfo(Integer deptId, String doctorName) {
        Page<Object> page = PageUtils.buildPage();
        log.debug("查询替诊分页信息，deptId={}, doctorNameProvided={}", deptId, doctorName != null && !doctorName.isEmpty());
        return PageUtils.buildDataInfo(this.baseMapper.getScheduleReplacePageInfo(page, deptId, doctorName));
    }
}
