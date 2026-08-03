package com.xinhis.hospital.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.xinhis.hospital.model.RefundRecord;
import org.apache.ibatis.annotations.Param;

import java.util.Date;
import java.util.Map;

/**
 * 退款记录数据持久层接口。
 */
public interface RefundRecordMapper extends BaseMapper<RefundRecord> {
    /**
     * 分页查询退款记录列表。
     */
    Page<Map<String, Object>> getRefundRecordList(Page page, @Param("payType") Integer payType, @Param("payModel") Integer payModel, @Param("name") String name);

    /**
     * 根据支付记录ID查询退款记录。
     */
    RefundRecord selectByPayId(@Param("payRecordId") Integer payRecordId);

    /**
     * 更新退款状态为成功。
     */
    int updateRefundStatusToSuccess(@Param("id") Integer id, @Param("time") Date time);

    /**
     * 更新退款状态为失败。
     */
    int updateRefundStatusToFailure(@Param("id") Integer id);
}
