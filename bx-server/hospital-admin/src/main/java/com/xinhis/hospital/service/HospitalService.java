package com.xinhis.hospital.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.mapper.HospitalMapper;
import com.xinhis.hospital.model.Hospital;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 医院基础信息服务，提供默认医院信息的查询封装。
 */
@Service
public class HospitalService extends ServiceImpl<HospitalMapper, Hospital> {
    private static final Logger log = LoggerFactory.getLogger(HospitalService.class);

    /**
     * 获取系统默认使用的医院信息。
     *
     * @return 医院基础信息，通常取列表中的第一条记录
     */
    public Hospital getDefaultHospital() {
        List<Hospital> hospitals = list();
        log.debug("查询默认医院信息，当前可用医院数量={}", hospitals == null ? 0 : hospitals.size());
        return hospitals.get(0);
    }
}
