package com.hospital.server.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.mapper.ScheduleDetailMapper;
import com.hospital.server.mapper.ScheduleInfoMapper;
import com.hospital.server.model.ScheduleDetail;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;

@Service
public class ScheduleDetailService extends ServiceImpl<ScheduleDetailMapper, ScheduleDetail> {

    @Resource
    private ScheduleInfoMapper scheduleInfoMapper;

    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void updateRemain(Integer scheduleInfoId, Integer detailId) {
        getBaseMapper().updateNumByRegister(detailId);
        this.scheduleInfoMapper.updateNumByRegister(scheduleInfoId);
    }
}
