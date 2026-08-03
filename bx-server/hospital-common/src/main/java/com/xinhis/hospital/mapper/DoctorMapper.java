package com.xinhis.hospital.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.xinhis.hospital.model.Doctor;
import org.apache.ibatis.annotations.Param;
import org.springframework.web.servlet.tags.BindTag;

import java.util.List;

/**
 * 医生信息数据持久层接口。
 */
public interface DoctorMapper extends BaseMapper<Doctor> {
    /**
     * 根据 HIS 医生ID查询医生。
     */
    Doctor selectByHisDoctorId(@Param("hisDoctorId") String hisDoctorId);

    /**
     * 查询门诊医生列表。
     */
    List<Doctor> getOutpatientDoctors();

    /**
     * 根据 HIS 科室ID查询门诊医生。
     */
    List<Doctor> getOutpatientDoctorsByDeptId(String hisDeptId);

    /**
     * 查询某科室下可用医生。
     */
    List<Doctor> selectEnabledDoctorsByHisDeptId(@Param("hisDeptId") String hisDeptId);

    /**
     * 分页查询关注医生列表。
     */
    IPage<Doctor> selectFollowPage(Page page, @Param("userId") Integer userId);

    /**
     * 查询专科医生列表。
     */
    List<Doctor> selectBySpecial();

    /**
     * 统计专科医生数量。
     */
    int countBySpecial();

    /**
     * 按科室和条件查询医生列表。
     */
    Page<Doctor> selectListByDepartmentDoctor(Page page,
                                              @Param("hisDeptId") String hisDeptId,
                                              @Param(BindTag.STATUS_VARIABLE_NAME) Integer status,
                                              @Param("doctorName") String doctorName,
                                              @Param("deptId") Integer deptId,
                                              @Param("doctorIds") List<Integer> doctorIds,
                                              @Param("orderWay") Integer orderWay);

    /**
     * 按科室和条件查询 接诊医生列表。
     */
    List<Doctor> selectListByDepartmentDoctorOutpatient (@Param("hisDeptId") String hisDeptId,
                                                      @Param(BindTag.STATUS_VARIABLE_NAME) Integer status,
                                                      @Param("doctorName") String doctorName,
                                                      @Param("deptId") Integer deptId,
                                                      @Param("doctorIds") List<Integer> doctorIds,
                                                      @Param("orderWay") Integer orderWay);
}
