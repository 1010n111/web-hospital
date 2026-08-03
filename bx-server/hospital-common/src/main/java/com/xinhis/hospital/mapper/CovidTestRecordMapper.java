package com.xinhis.hospital.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.xinhis.hospital.model.CovidTestRecord;

import java.util.List;

/**
 * 核酸检测记录数据持久层接口。
 */
public interface CovidTestRecordMapper extends BaseMapper<CovidTestRecord> {
    /**
     * 根据订单号查询记录。
     */
    CovidTestRecord selectByOrderId(String orderId);

    /**
     * 查询患者已支付的检测记录。
     */
    List<CovidTestRecord> selectByPatientIdAndPaySuccess(Integer patientId);

    /**
     * 查询患者检测记录。
     */
    List<CovidTestRecord> selectOneByPatientID(Integer id);
}
