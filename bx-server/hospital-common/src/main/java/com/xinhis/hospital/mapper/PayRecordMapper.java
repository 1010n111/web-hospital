package com.xinhis.hospital.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.xinhis.hospital.model.PayRecord;
import org.apache.ibatis.annotations.Param;
import org.apache.xalan.templates.Constants;

import java.math.BigDecimal;
import java.util.Date;
import java.util.Map;

/**
 * 支付记录数据持久层接口。
 */
public interface PayRecordMapper extends BaseMapper<PayRecord> {
    /**
     * 更新为支付成功。
     */
    int updateToPaymentSucceed(@Param("payRecordId") Integer payRecordId, @Param("transactionId") String transactionId, @Param("paymentSucceedDate") Date paymentSucceedDate);

    /**
     * 更新为支付取消。
     */
    int updatePayStateToCancel(@Param("payRecordId") Integer payRecordId);

    /**
     * 根据订单号查询支付记录。
     */
    PayRecord selectByOrderId(@Param("orderId") String orderId);

    /**
     * 根据订单号和支付方式查询支付记录。
     */
    PayRecord selectByOrderIdAndPayMode(@Param("orderId") String orderId, @Param("payMode") Integer payMode);

    /**
     * 根据微信支付订单号查询支付记录。
     */
    PayRecord selectByOutTradeNo(String outTradeNo);

    /**
     * 回写微信支付订单号。
     */
    int updateOutTradeNo(@Param("payRecordId") Integer payRecordId, @Param("outTradeNo") String outTradeNo);

    /**
     * 回写服务商订单号。
     */
    int updateAgtOrdNum(@Param("payRecordId") Integer payRecordId, @Param("agtOrdNum") String agtOrdNum);

    /**
     * 更新为退款状态。
     */
    int updatePayStateToRefund(@Param("payRecordId") Integer payRecordId, @Param(Constants.ATTRNAME_AMOUNT) BigDecimal amount);

    /**
     * 分页查询支付记录。
     */
    Page<Map<String, Object>> getPayRecordList(Page page, @Param("payType") Integer payType, @Param("payModel") Integer payModel, @Param("name") String name);

    /**
     * 关闭超时未支付记录。
     */
    int closeTimeoutPayRecord();

    /**
     * 按订单号关闭超时未支付记录。
     */
    int closeTimeoutPayRecordByOrderId(@Param("orderId") String orderId, @Param("payState") Integer payState);

    /**
     * 查询今日支付汇总。
     */
    Map<String, Object> getTodaySummary();

    /**
     * 更新 HIS 同步状态。
     */
    int updateHisSyncStatus(@Param("id") Integer id, @Param("syncStaus") Integer syncStaus);

    /**
     * 备份指定创建时间范围内的支付记录。
     */
    int backupPayRecordsByCreateTimeRange(@Param("startTime") Date startTime,
                                          @Param("endTime") Date endTime,
                                          @Param("backupDate") java.sql.Date backupDate);
}
