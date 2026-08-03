package com.hospital.server.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.hospital.server.model.Patient;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

/**
 * 就诊人数据持久层接口。
 */
public interface PatientMapper extends BaseMapper<Patient> {
    /**
     * 查询用户默认就诊人。
     */
    Patient selectDefault(Integer userId);

    /**
     * 分页查询就诊人列表。
     */
    Page<Map<String, Object>> getPatientList(Page page, @Param("patient") Patient patient);

    /**
     * 统计用户就诊人数量。
     */
    int countByUserId(@Param("userId") Integer userId, @Param("isDefault") Integer isDefault);

    /**
     * 查询用户最近一次就诊记录对应的就诊人。
     */
    Patient selectByLastRecord(@Param("userId") Integer userId);

    /**
     * 将指定就诊人设置为默认。
     */
    int updateToDefaultById(@Param("id") Integer id);

    /**
     * 将指定就诊人取消默认。
     */
    int updateToNotDefaultById(@Param("id") Integer id);

    /**
     * 查询用户全部就诊人。
     */
    List<Patient> selectAllPatient(@Param("userId") Integer userId);

    /**
     * 分页查询用户就诊人。
     */
    IPage<Patient> selectPatientPage(Page<Patient> page, @Param("userId") Integer userId);
}
