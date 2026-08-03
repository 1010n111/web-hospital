package com.hospital.server.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.mapper.DepartmentDoctorMapper;
import com.hospital.server.model.DepartmentDoctor;
import org.springframework.stereotype.Service;

/**
 * 科室与医生关联信息服务。
 *
 * <p>当前仅继承 MyBatis-Plus 的通用服务能力，供上层业务直接复用。</p>
 */
@Service
public class DepartmentDoctorService extends ServiceImpl<DepartmentDoctorMapper, DepartmentDoctor> {
}
