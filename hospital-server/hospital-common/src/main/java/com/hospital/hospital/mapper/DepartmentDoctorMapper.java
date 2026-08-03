package com.hospital.server.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.hospital.server.model.DepartmentDoctor;
import org.apache.ibatis.annotations.Delete;

/**
 * 科室医生关联数据持久层接口。
 */
public interface DepartmentDoctorMapper extends BaseMapper<DepartmentDoctor> {
    /**
     * 清空科室医生关联。
     */
    @Delete({"delete from t_department_doctor"})
    int deleteAll();
}
