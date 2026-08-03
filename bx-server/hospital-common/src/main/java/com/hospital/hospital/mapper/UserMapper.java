package com.hospital.server.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.hospital.server.model.User;
import org.apache.ibatis.annotations.Param;

/**
 * 用户数据持久层接口。
 */
public interface UserMapper extends BaseMapper<User> {
    /**
     * 根据 openid 和来源查询用户。
     */
    User selectByOpenIdAndSource(@Param("openid") String openid, @Param("source") int source);
}
