package com.hospital.server.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.hospital.server.model.InpatientInfo;
import org.apache.ibatis.annotations.Param;

/**
 * 住院信息数据持久层接口。
 */
public interface InpatientInfoMapper extends BaseMapper<InpatientInfo> {
    /**
     * 根据住院登记号、住院号和患者ID查询住院信息。
     */
    InpatientInfo selectByZyRegisterIdAndadmissionNum(@Param("zyRegisterId") String zyRegisterId, @Param("admissionNum") String admissionNum, @Param("patientId") Integer patientId);
}
