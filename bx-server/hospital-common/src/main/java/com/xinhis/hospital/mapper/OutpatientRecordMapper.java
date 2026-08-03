package com.xinhis.hospital.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.xinhis.hospital.model.OutpatientRecord;
import org.apache.ibatis.annotations.Param;
import org.springframework.web.servlet.tags.BindTag;

import java.util.List;

/**
 * 门诊记录数据持久层接口。
 */
public interface OutpatientRecordMapper extends BaseMapper<OutpatientRecord> {
    /**
     * 根据费用单ID集合查询门诊记录。
     */
    List<OutpatientRecord> selectByFeeBillIds(@Param("feeBillIds") List<String> feeBillIds);

    /**
     * 查询门诊费用单对应记录。
     */
    OutpatientRecord selectByFeeBillId(@Param("userId") Integer userId, @Param("patientId") Integer patientId, @Param("registerId") String registerId, @Param("feeBillIds") String feeBillIds);

    /**
     * 回写订单号。
     */
    int updateOutTradeNoById(@Param("id") Integer id, @Param("outTradeNo") String outTradeNo);

    /**
     * 更新为支付成功。
     */
    int updateToPaymentSucceed(@Param("id") Integer id);

    /**
     * 根据微信支付订单号查询门诊记录。
     */
    OutpatientRecord selectByOutTradeNo(String outTradeNo);

    /**
     * 根据微信支付订单号查询门诊记录列表。
     */
    List<OutpatientRecord> selectListByOutTradeNo(String outTradeNo);

    /**
     * 根据订单号查询门诊记录。
     */
    OutpatientRecord selectByOrderId(String orderId);

    /**
     * 根据费用单ID集合查询患者门诊记录。
     */
    List<OutpatientRecord> selectByPatientByBillIds(@Param("feeBillIds") List<String> feeBillIds);

    /**
     * 根据患者和就诊状态查询门诊记录。
     */
    List<OutpatientRecord> selectByPatient(@Param("patientId") Integer patientId, @Param(BindTag.STATUS_VARIABLE_NAME) Integer status, @Param("hisRegisterId") String hisRegisterId);
}
