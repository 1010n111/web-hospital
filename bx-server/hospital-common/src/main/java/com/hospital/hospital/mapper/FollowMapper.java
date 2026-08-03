package com.hospital.server.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.hospital.server.model.Follow;
import org.apache.ibatis.annotations.Param;

/**
 * 医生关注关系数据持久层接口。
 */
public interface FollowMapper extends BaseMapper<Follow> {
    /**
     * 删除医生与用户的关注关系。
     */
    int deleteByDoctorAndUser(@Param("doctorId") Integer doctorId, @Param("userId") Integer userId);

    /**
     * 统计医生关注数量。
     */
    int countByDoctorId(@Param("userId") Integer userId, @Param("doctorId") Integer doctorId);
}
