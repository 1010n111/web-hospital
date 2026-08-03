package com.xinhis.hospital.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.xinhis.hospital.model.Message;
import org.apache.ibatis.annotations.Param;

/**
 * 消息记录数据持久层接口。
 */
public interface MessageMapper extends BaseMapper<Message> {
    /**
     * 更新消息状态。
     */
    int updateStatus(@Param("id") Integer id, @Param("statusId") Integer statusId);
}
