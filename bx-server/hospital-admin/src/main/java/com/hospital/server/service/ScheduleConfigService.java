package com.hospital.server.service;

import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.mapper.ScheduleConfigMapper;
import com.hospital.server.model.ScheduleConfig;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

/**
 * 排班配置服务，负责按号别查询排班配置。
 */
@Service
public class ScheduleConfigService extends ServiceImpl<ScheduleConfigMapper, ScheduleConfig> {
    private static final Logger log = LoggerFactory.getLogger(ScheduleConfigService.class);

    /**
     * 根据就诊类型查询排班配置。
     *
     * @param visitType 就诊类型
     * @return 对应的排班配置
     */
    public ScheduleConfig getScheduleConfigByType(Integer visitType) {
        log.debug("查询排班配置，visitType={}", visitType);
        return getOne(new LambdaQueryWrapper<ScheduleConfig>().eq(ScheduleConfig::getVisitType, visitType));
    }
}
