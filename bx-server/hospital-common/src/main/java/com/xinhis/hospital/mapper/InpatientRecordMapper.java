package com.xinhis.hospital.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.xinhis.hospital.model.InpatientRecord;
import org.apache.ibatis.annotations.Param;

/**
 * 住院记录数据持久层接口。
 */
public interface InpatientRecordMapper extends BaseMapper<InpatientRecord> {
    /**
     * 更新为支付成功。
     */
    int updateToPaymentSucceed(@Param("id") Integer id);

    /**
     * 回写订单号。
     */
    int updateOutTradeNo(@Param("id") Integer id, @Param("outTradeNo") String outTradeNo);

    /**
     * 根据订单号查询住院记录。
     */
    InpatientRecord selectByOrderId(String orderId);
}
