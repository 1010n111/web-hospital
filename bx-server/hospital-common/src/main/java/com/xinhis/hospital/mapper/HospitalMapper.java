package com.xinhis.hospital.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.xinhis.hospital.model.Hospital;

/**
 * 医院基础信息数据持久层接口。
 */
public interface HospitalMapper extends BaseMapper<Hospital> {
    /**
     * 查询医院基础信息。
     */
    Hospital selectHospital();
}
