package com.hospital.server.service.weapp;

import com.hospital.server.exception.CustomException;
import com.hospital.server.mapper.CovidTestRecordMapper;
import com.hospital.server.mapper.OutpatientRecordMapper;
import com.hospital.server.mapper.RegisterRecordMapper;
import com.hospital.server.model.*;
import com.hospital.server.model.vo.HisRefundVo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.math.BigDecimal;
import java.util.List;

@Service
public class HisRefundService {
    private static final Logger log = LoggerFactory.getLogger(HisRefundService.class);

    @Autowired
    private PayRecordService payRecordService;

    @Autowired
    private RegisterRecordMapper registerRecordMapper;

    @Autowired
    private OutpatientRecordMapper outpatientRecordMapper;

    @Resource
    private CovidTestRecordMapper covidTestRecordMapper;

    @Autowired
    private InpatientRecordService inpatientRecordService;

    /**
     * HIS 发起挂号退款，先做本地校验，再路由到支付退款流程。
     */
    @Transactional(rollbackFor = {Exception.class})
    public String cancelRegister(HisRefundVo vo) throws Exception {
        log.info("HIS发起挂号退款，payRecordId:{}", vo.getPayRecordId());
        PayRecord payRecord = this.payRecordService.selectByOutTradeNo(vo.getPayRecordId());
        if (payRecord == null) {
            log.warn("HIS挂号退款未找到支付记录，payRecordId:{}", vo.getPayRecordId());
            throw new CustomException("未找到对应的支付记录");
        }
        if (payRecord.getPayState().intValue() != 1) {
            log.warn("HIS挂号退款支付状态不允许退款，payRecordId:{}，payState:{}", vo.getPayRecordId(), payRecord.getPayState());
            throw new CustomException("当前状态不是已支付不能退款");
        }
        RegisterRecord registerRecord = this.registerRecordMapper.selectByOrderId(payRecord.getOrderId());
        if (registerRecord == null) {
            log.warn("HIS挂号退款未找到挂号记录，payRecordId:{}，orderId:{}", vo.getPayRecordId(), payRecord.getOrderId());
            throw new CustomException("未找到对应的挂号记录");
        }
        if (vo.getRefundAmount().compareTo(payRecord.getPayAmount()) > 0) {
            log.warn("HIS挂号退款金额超过支付金额，payRecordId:{}", vo.getPayRecordId());
            throw new CustomException("退款金额不能大于支付金额");
        }
        String refundId = refund(payRecord, vo.getRefundAmount());
        log.info("HIS挂号退款已提交，payRecordId:{}，refundId:{}", vo.getPayRecordId(), refundId);
        return refundId;
    }

    /**
     * HIS 发起门诊类退款，按支付记录类型路由到门诊或核酸退款。
     */
    @Transactional(rollbackFor = Exception.class)
    public String patientRefund(HisRefundVo vo) throws Exception {
        log.info("HIS发起门诊类退款，payRecordId:{}", vo.getPayRecordId());
        PayRecord payRecord = this.payRecordService.selectByOutTradeNo(vo.getPayRecordId());
        if (payRecord != null) {
            log.info("HIS门诊类退款匹配门诊支付记录，outTradeNo:{}", vo.getPayRecordId());
            return outpatientRefund(vo);
        }
        PayRecord payRecord2 = this.payRecordService.selectByOrderId(vo.getPayRecordId());
        if (payRecord2 != null) {
            log.info("HIS门诊类退款匹配核酸支付记录，orderId:{}", vo.getPayRecordId());
            return covidRefund(vo);
        }
        log.warn("HIS门诊类退款未找到支付记录，payRecordId:{}", vo.getPayRecordId());
        throw new CustomException("未找到对应的支付记录!");
    }

    /**
     * HIS 发起住院退款，校验住院缴费记录后进入支付退款流程。
     */
    @Transactional(rollbackFor = {Exception.class})
    public String inpatientRefund(HisRefundVo vo) throws Exception {
        log.info("HIS发起住院退款，payRecordId:{}", vo.getPayRecordId());
        PayRecord payRecord = this.payRecordService.selectByOutTradeNo(vo.getPayRecordId());
        if (payRecord == null) {
            log.warn("HIS住院退款未找到支付记录，payRecordId:{}", vo.getPayRecordId());
            throw new CustomException("未找到对应的支付记录!");
        }
        InpatientRecord inpatientRecord = this.inpatientRecordService.getRecordByOutTradeNo(vo.getPayRecordId());
        if (inpatientRecord == null) {
            log.warn("HIS住院退款未找到住院记录，payRecordId:{}", vo.getPayRecordId());
            throw new CustomException("未找到对应的押金缴费记录");
        }
        String refundId = refund(payRecord, vo.getRefundAmount());
        log.info("HIS住院退款已提交，payRecordId:{}，refundId:{}", vo.getPayRecordId(), refundId);
        return refundId;
    }

    /**
     * HIS 发起门诊退款，校验门诊缴费记录后进入支付退款流程。
     */
    @Transactional(rollbackFor = {Exception.class})
    public String outpatientRefund(HisRefundVo vo) throws Exception {
        log.info("HIS发起门诊退款，payRecordId:{}", vo.getPayRecordId());
        PayRecord payRecord = this.payRecordService.selectByOutTradeNo(vo.getPayRecordId());
        if (payRecord == null) {
            log.warn("HIS门诊退款未找到支付记录，payRecordId:{}", vo.getPayRecordId());
            throw new CustomException("未找到对应的支付记录!");
        }
        if (payRecord.getPayState().intValue() != 1) {
            log.warn("HIS门诊退款支付状态不允许退款，payRecordId:{}，payState:{}", vo.getPayRecordId(), payRecord.getPayState());
            throw new CustomException("当前状态不是已支付不能退款~");
        }
        List<OutpatientRecord> outpatientRecord = this.outpatientRecordMapper.selectListByOutTradeNo(vo.getPayRecordId());
        if (outpatientRecord == null || outpatientRecord.size() == 0) {
            log.warn("HIS门诊退款未找到门诊记录，payRecordId:{}", vo.getPayRecordId());
            throw new CustomException("未找到对应的门诊缴费记录");
        }
        String refundId = refund(payRecord, vo.getRefundAmount());
        log.info("HIS门诊退款已提交，payRecordId:{}，refundId:{}", vo.getPayRecordId(), refundId);
        return refundId;
    }

    /**
     * HIS 发起核酸退款，校验核酸缴费记录后进入支付退款流程。
     */
    @Transactional(rollbackFor = {Exception.class})
    public String covidRefund(HisRefundVo vo) throws Exception {
        log.info("HIS发起核酸退款，orderId:{}", vo.getPayRecordId());
        PayRecord payRecord = this.payRecordService.selectByOrderId(vo.getPayRecordId());
        if (payRecord == null) {
            log.warn("HIS核酸退款未找到支付记录，orderId:{}", vo.getPayRecordId());
            throw new CustomException("未找到对应的支付记录!");
        }
        if (payRecord.getPayState().intValue() != 1) {
            log.warn("HIS核酸退款支付状态不允许退款，orderId:{}，payState:{}", vo.getPayRecordId(), payRecord.getPayState());
            throw new CustomException("当前状态不是已支付不能退款~");
        }
        CovidTestRecord covidTestRecord = this.covidTestRecordMapper.selectByOrderId(vo.getPayRecordId());
        if (covidTestRecord == null) {
            log.warn("HIS核酸退款未找到核酸记录，orderId:{}", vo.getPayRecordId());
            throw new CustomException("未找到对应的核酸检查缴费记录");
        }
        String refundId = refund(payRecord, vo.getRefundAmount());
        log.info("HIS核酸退款已提交，orderId:{}，refundId:{}", vo.getPayRecordId(), refundId);
        return refundId;
    }

    private String refund(PayRecord payRecord, BigDecimal refundAmt) {
        // HIS已完成退款资格校验，这里只负责创建支付渠道退款并生成退款记录。
        if (refundAmt.compareTo(payRecord.getPayAmount()) > 0) {
            throw new CustomException("退款金额不能大于支付金额");
        }
        log.info("提交支付渠道退款，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getOrderId());
        String refundId = this.payRecordService.refund(payRecord.getId(), refundAmt);
        return refundId;
    }
}
