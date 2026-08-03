package com.xinhis.hospital.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.xinhis.hospital.model.RegisterRecord;
import com.xinhis.hospital.vo.app.RegisterRecordControllerVO;
import org.apache.ibatis.annotations.Param;

import java.util.Date;
import java.util.List;

/**
 * 挂号记录数据持久层接口。
 */
public interface RegisterRecordMapper extends BaseMapper<RegisterRecord> {
    /**
     * 回写订单号。
     */
    int updateOutTradeNoById(@Param("id") Integer id, @Param("outTradeNo") String outTradeNo);

    /**
     * 根据订单号查询挂号记录。
     */
    RegisterRecord selectByOrderId(@Param("orderId") String orderId);

    /**
     * 更新为支付成功状态。
     */
    int updateStateToPaymentSucceed(@Param("id") Integer id);

    /**
     * 更新为取消状态。
     */
    int updateStateToCancel(@Param("id") Integer id);

    /**
     * 查询挂号列表。
     */
    List<RegisterRecordControllerVO.ListItem> selectByList(@Param("userId") Integer userId, @Param("patientId") Integer patientId, @Param("hisHisRegRecordIds") List<String> hisHisRegRecordIds, @Param("unPayment") boolean unPayment);

    /**
     * 查询挂号详情。
     */
    RegisterRecordControllerVO.DetailRes selectDetailById(@Param("id") Integer id);

    /**
     * 查询超时未支付的挂号记录。
     */
    List<RegisterRecord> getTimeOutRegisterRecordList();

    /**
     * 超时取消挂号记录。
     */
    int timeoutCancel(Integer id);

    /**
     * 根据微信订单号查询挂号记录。
     */
    RegisterRecord selectByOutTradeNo(String outTradeNo);

    /**
     * 统计挂号次数。
     */
    int countByRegisterRecord(@Param("doctorId") Integer doctorId, @Param("visitDate") Date visitDate, @Param("patientId") Integer patientId);

    /**
     * 根据 HIS 挂号记录ID查询挂号记录。
     */
    RegisterRecord selectByHisRegisterRecordId(@Param("hisRegisterRecordId") String hisRegisterRecordId);

    /**
     * 根据 HIS 挂号记录ID查询挂号详情。
     */
    RegisterRecordControllerVO.DetailRes selectDetailByHisRegisterRecordId(@Param("hisRegisterRecordId") String hisRegisterRecordId);

    /**
     * 批量查询 HIS 挂号记录对应的挂号记录。
     */
    List<RegisterRecord> selectByHisHisRegRecordIds(@Param("hisHisRegRecordIds") List<String> hisHisRegRecordIds);
}
