package com.hospital.server.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.hospital.server.model.ScheduleDetail;
import com.hospital.server.vo.app.DoctorControllerVO;
import org.apache.ibatis.annotations.Param;

import java.util.Date;
import java.util.List;
import java.util.Map;

/**
 * 排班明细数据持久层接口。
 */
public interface ScheduleDetailMapper extends BaseMapper<ScheduleDetail> {
    /**
     * 查询医生排班明细。
     */
    List<DoctorControllerVO.ScheduleDetailVO> selectWithDoctorDetail(@Param("doctorId") Integer doctorId, @Param("dateFrom") Date dateFrom, @Param("dateThru") Date dateThru);

    /**
     * 挂号后扣减明细号源。
     */
    int updateNumByRegister(@Param("id") Integer id);

    /**
     * 支付成功后扣减明细号源。
     */
    int updateNumByRegisterPaymentSucceed(@Param("id") Integer id);

    /**
     * 取消挂号后回退明细号源。
     */
    int updateNumByRegisterCancel(@Param("id") Integer id, @Param("updateLockNum") boolean updateLockNum);

    /**
     * 增加明细号源。
     */
    int addNum(@Param("id") Integer id, @Param("num") Integer num);

    /**
     * 查询某排班下的明细列表。
     */
    List<Map<String, Object>> getScheduleDetails(Integer scheduleId);

    /**
     * 超时释放锁定号源。
     */
    int timeoutUnlock(Integer id, Integer currentLockNum);

    /**
     * 查询明细剩余号源。
     */
    Map<String, Object> selectLockRemainNum(@Param("detailId") Integer detailId);

    /**
     * 按科室查询剩余号源。
     */
    List<Map<String, Object>> selectRemainNumByDeptId(@Param("deptId") Integer deptId, @Param("beginVisitDate") String beginVisitDate, @Param("endVisitDate") String endVisitDate);
}
