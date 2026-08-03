package com.hospital.server.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.hospital.server.model.Doctor;
import com.hospital.server.model.ScheduleInfo;
import com.hospital.server.vo.app.DoctorControllerVO;
import org.apache.ibatis.annotations.Param;

import java.util.Date;
import java.util.List;

/**
 * 排班信息数据持久层接口。
 */
public interface ScheduleInfoMapper extends BaseMapper<ScheduleInfo> {
    /**
     * 查询医生排班详情。
     */
    List<DoctorControllerVO.ScheduleInfoVO> selectWithDoctorDetail(@Param("doctorId") Integer doctorId, @Param("dateFrom") Date dateFrom, @Param("dateThru") Date dateThru);

    /**
     * 挂号后扣减号源。
     */
    int updateNumByRegister(@Param("id") Integer id);

    /**
     * 取消挂号后回退号源。
     */
    int updateNumByRegisterCancel(@Param("id") Integer id);

    /**
     * 增加排班号源总量。
     */
    int addNumSchedule(@Param("id") Integer id, @Param("totalNum") Integer totalNum);

    /**
     * 超时解锁号源。
     */
    int timeoutUnlock(@Param("id") Integer id, @Param("currentRemainNum") Integer currentRemainNum);

    /**
     * 查询可挂号医生列表。
     */
    List<Doctor> selectScheduleDoctorList(@Param("visitDate") String visitDate, @Param("deptId") Integer deptId, @Param("visitType") Integer visitType);
}
