package com.hospital.server.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.hospital.server.model.RegisterType;

/**
 * 挂号类型数据持久层接口。
 */
public interface RegisterTypeMapper extends BaseMapper<RegisterType> {
    /**
     * 根据 HIS 挂号类型ID查询挂号类型。
     */
    RegisterType getRegisterTypeByHisId(String hisRegTypeId);
}
