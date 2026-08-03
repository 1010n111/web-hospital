package com.xinhis.hospital.service.weapp;

import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.xinhis.hospital.config.HisConfig;
import com.xinhis.hospital.enums.PayStatusEnum;
import com.xinhis.hospital.enums.PayTypeEnum;
import com.xinhis.hospital.enums.SyncStatusEnum;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.feign.WrapperHisRemoteService;
import com.xinhis.hospital.mapper.*;
import com.xinhis.hospital.model.*;
import com.xinhis.hospital.vo.*;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.Date;
import java.util.List;
import java.util.Objects;

@Service
public class HisSyncService {
    private static final Logger log = LoggerFactory.getLogger(HisSyncService.class);

    @Autowired
    private HisConfig hisConfig;

    @Autowired
    private WrapperHisRemoteService wrapperHisRemoteService;

    @Autowired
    private PayRecordMapper payRecordMapper;

    @Autowired
    private PatientMapper patientMapper;

    @Autowired
    private RegisterRecordMapper registerRecordMapper;

    @Autowired
    private InpatientRecordMapper inpatientRecordMapper;

    @Autowired
    private OutpatientRecordMapper outpatientRecordMapper;

    @Resource
    private CovidTestRecordMapper covidTestRecordMapper;

    @Resource
    private TestCovid19Service testCovid19Service;

    @Autowired
    private DoctorMapper doctorMapper;

    @Autowired
    private RefundRecordMapper refundRecordMapper;

    @Autowired
    private PayRecordService payRecordService;

    /**
     * 挂号支付成功后同步 HIS 挂号记录，并回写本地同步状态。
     */
    @Transactional
    public void registerSyncHis(Integer payRecordId) {
        PayRecord payRecord = this.payRecordMapper.selectById(payRecordId);
        log.info("准备同步挂号支付到HIS，payRecordId:{}", payRecordId);
        if (payRecord == null || !Objects.equals(payRecord.getPayState(), PayStatusEnum.SUCCESS.getValue())) {
            throw new CustomException("支付记录不存在，或者 不是支付成功状态！");
        }
        log.info("挂号支付同步HIS校验通过，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getOrderId());
        if (!Objects.equals(PayTypeEnum.REG.getValue(), payRecord.getPayType())) {
            throw new CustomException("当前支付记录不是挂号费支付记录！");
        }
        if (Objects.equals(payRecord.getSyncStatus(), SyncStatusEnum.SUCCESS.getValue())) {
            throw new CustomException("当前订单已同步，无需重复同步！");
        }
        Patient patient = this.patientMapper.selectById(payRecord.getPatientId());
        if (patient == null) {
            throw new CustomException("同步失败，就诊人信息不存在！");
        }
        RegisterRecord record = this.registerRecordMapper.selectByOrderId(payRecord.getOrderId());
        if (record == null) {
            throw new CustomException("同步失败，挂号记录不存在！");
        }
        Doctor doctor = this.doctorMapper.selectById(record.getDoctorId());
        if (doctor == null) {
            throw new CustomException("同步失败，医生信息不存在！");
        }
        ReqHisRegisterVo vo = new ReqHisRegisterVo();
        vo.setDeptId(doctor.getHisDeptId());
        vo.setDoctorId(doctor.getHisDoctorId());
        vo.setName(patient.getName());
        vo.setCardNo(patient.getCardNo());
        vo.setSex(patient.getSex().toString());
        vo.setEmail(patient.getEmail());
        vo.setAddress(patient.getAddress());
        vo.setMobile(patient.getMobile());
        vo.setRegTypeId(record.getRegTypeId());
        vo.setRegFee(record.getRegFee().add(record.getCheckFee()));
        vo.setOrderId(payRecord.getOutTradeNo());
        vo.setPayModel(payRecord.getPayModel().toString());
        vo.setPayTime(DateUtil.format(payRecord.getPayTime(), DatePattern.PURE_DATETIME_PATTERN));
        String data = DateUtil.format(record.getVisitDate(), DatePattern.PURE_DATE_PATTERN) + DateUtil.format(record.getBeginTime(), "HHmm");
        vo.setDate(data);
        vo.setAgtOrdNum(payRecord.getAgtOrdNum());
        vo.setCreateUserID(this.hisConfig.getCreateUserID());
        // 支付已成功后调用HIS落挂号记录，后续本地同步状态依赖该调用成功。
        log.info("调用HIS挂号接口，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getOrderId());
        RespHisRegisterVo respVo = this.wrapperHisRemoteService.hisRegister(vo);
        log.info("HIS挂号接口调用成功，payRecordId:{}", payRecord.getId());
        int cnt = this.payRecordMapper.updateHisSyncStatus(payRecord.getId(), SyncStatusEnum.SUCCESS.getValue());
        if (cnt != 1) {
            throw new CustomException("更新订单同步状态失败");
        }
        log.info("挂号同步本地状态更新完成，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getOrderId());
        record.setHisRegisterId(respVo.getRegisterId());
        record.setHisPatientMzNo(respVo.getPatientMZNo());
        record.setSyncStatus(SyncStatusEnum.SUCCESS.getValue());
        record.setUpdateBy("system");
        record.setUpdateTime(new Date());
        this.registerRecordMapper.updateById(record);
        log.info("挂号同步记录更新完成，payRecordId:{}，registerRecordId:{}", payRecord.getId(), record.getId());
    }

    /**
     * 预约挂号支付成功后同步 HIS 预约挂号记录，并回写本地同步状态。
     */
    @Transactional
    public void bookingRegisterSyncHis(Integer payRecordId) {
        PayRecord payRecord = this.payRecordMapper.selectById(payRecordId);
        log.info("准备同步预约挂号支付到HIS，payRecordId:{}", payRecordId);
        if (payRecord == null || !Objects.equals(payRecord.getPayState(), PayStatusEnum.SUCCESS.getValue())) {
            throw new CustomException("支付记录不存在，或者 不是支付成功状态！");
        }
        log.info("预约挂号支付同步HIS校验通过，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getOrderId());
        if (!Objects.equals(PayTypeEnum.REG.getValue(), payRecord.getPayType())) {
            throw new CustomException("当前支付记录不是挂号费支付记录！");
        }
        if (Objects.equals(payRecord.getSyncStatus(), SyncStatusEnum.SUCCESS.getValue())) {
            throw new CustomException("当前订单已同步，无需重复同步！");
        }
        Patient patient = this.patientMapper.selectById(payRecord.getPatientId());
        if (patient == null) {
            throw new CustomException("同步失败，就诊人信息不存在！");
        }
        RegisterRecord record = this.registerRecordMapper.selectByOrderId(payRecord.getOrderId());
        if (record == null) {
            throw new CustomException("同步失败，挂号记录不存在！");
        }
        Doctor doctor = this.doctorMapper.selectById(record.getDoctorId());
        if (doctor == null) {
            throw new CustomException("同步失败，医生信息不存在！");
        }
        ReqHisBookingRegisterVo vo = new ReqHisBookingRegisterVo();
        vo.setDeptId(doctor.getHisDeptId());
        vo.setDoctorId(doctor.getHisDoctorId());
        vo.setName(patient.getName());
        vo.setCardNo(patient.getCardNo());
        vo.setSex(patient.getSex().toString());
        vo.setEmail(patient.getEmail());
        vo.setAddress(patient.getAddress());
        vo.setMobile(patient.getMobile());
        vo.setRegTypeId(record.getRegTypeId());
        vo.setOrderId(payRecord.getOutTradeNo());
        String data = DateUtil.format(record.getVisitDate(), DatePattern.PURE_DATE_PATTERN) + DateUtil.format(record.getBeginTime(), "HHmm");
        vo.setDate(data);
        vo.setCreateUserID(this.hisConfig.getCreateUserID());
        // 预约挂号支付成功后通知HIS确认预约号源。
        log.info("调用HIS预约挂号接口，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getOrderId());
        RespHisRegisterVo respVo = this.wrapperHisRemoteService.hisBookingRegister(vo);
        log.info("HIS预约挂号接口调用成功，payRecordId:{}", payRecord.getId());
        int cnt = this.payRecordMapper.updateHisSyncStatus(payRecord.getId(), SyncStatusEnum.SUCCESS.getValue());
        if (cnt != 1) {
            throw new CustomException("更新订单同步状态失败");
        }
        log.info("预约挂号同步本地状态更新完成，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getOrderId());
        record.setHisRegisterId(respVo.getRegisterId());
        record.setHisPatientMzNo(respVo.getPatientMZNo());
        record.setSyncStatus(SyncStatusEnum.SUCCESS.getValue());
        record.setUpdateBy("system");
        record.setUpdateTime(new Date());
        this.registerRecordMapper.updateById(record);
        log.info("预约挂号同步记录更新完成，payRecordId:{}，registerRecordId:{}", payRecord.getId(), record.getId());
    }

    /**
     * 取消挂号退款同步仅完成本地状态，HIS暂无取消接口可调用。
     */
    @Transactional
    public void cancelRegisterSyncHis(Integer refundRecordId) {
        completeCancelRegisterRefundSync(refundRecordId, "挂号", "同步失败，挂号记录不存在");
    }

    /**
     * 取消预约挂号退款同步仅完成本地状态，HIS暂无取消接口可调用。
     */
    @Transactional
    public void cancelBookingRegisterSyncHis(Integer refundRecordId) {
        completeCancelRegisterRefundSync(refundRecordId, "预约挂号", "同步失败，预约挂号记录不存在");
    }

    private void completeCancelRegisterRefundSync(Integer refundRecordId, String registerTypeName, String registerMissingMessage) {
        RefundRecord refundRecord = this.refundRecordMapper.selectById(refundRecordId);
        log.info("准备完成取消{}退款本地同步，refundRecordId:{}", registerTypeName, refundRecordId);
        if (refundRecord == null) {
            throw new CustomException("同步失败，退款记录不存在");
        }
        PayRecord payRecord = this.payRecordMapper.selectById(refundRecord.getPayRecordId());
        if (payRecord == null) {
            throw new CustomException("支付记录存在！");
        }
        RegisterRecord registerRecord = this.registerRecordMapper.selectByOrderId(payRecord.getOrderId());
        if (registerRecord == null) {
            throw new CustomException(registerMissingMessage);
        }
        refundRecord.setSyncStatus(SyncStatusEnum.SUCCESS.getValue());
        refundRecord.setUpdateBy("system");
        refundRecord.setUpdateTime(new Date());
        this.refundRecordMapper.updateById(refundRecord);
        log.info("取消{}退款无需同步HIS取消接口，已标记本地同步成功，refundRecordId:{}，payRecordId:{}，outTradeNo:{}", registerTypeName, refundRecord.getId(), payRecord.getId(), payRecord.getOutTradeNo());
    }

    /**
     * 门诊支付成功后同步 HIS 门诊结算信息，并回写本地同步状态。
     */
    @Transactional
    public void mzPaySyncHis(Integer payRecordId) {
        PayRecord payRecord = this.payRecordMapper.selectById(payRecordId);
        log.info("准备同步门诊缴费到HIS，payRecordId:{}", payRecordId);
        if (payRecord == null || payRecord.getPayState() != 1) {
            throw new CustomException("支付记录存在，或者 不是支付成功状态！");
        }
        OutpatientRecord outpatientRecord = this.outpatientRecordMapper.selectByOrderId(payRecord.getOrderId());
        if (outpatientRecord == null) {
            throw new CustomException("同步失败，门诊缴费不存在");
        }
        Patient patient = this.patientMapper.selectById(payRecord.getPatientId());
        if (patient == null) {
            throw new CustomException("同步失败，就诊人信息不存在！");
        }
        ReqHisMzSettlementVo vo = new ReqHisMzSettlementVo();
        vo.setCardNo(patient.getCardNo());
        vo.setOrderId(payRecord.getOutTradeNo());
        vo.setPayModel(payRecord.getPayModel() != null ? payRecord.getPayModel().toString() : "");
        vo.setRegisterId(outpatientRecord.getHisRegisterId());
        vo.setFeeBillId(outpatientRecord.getFeeBillIds());
        vo.setCreateUserID(this.hisConfig.getCreateUserID());
        if (StrUtil.isNotEmpty(payRecord.getCommMedicalAmt())) {
            vo.setMiPayAmount(payRecord.getCommMedicalAmt());
        }
        // 门诊支付成功后将结算信息推送HIS。
        log.info("调用HIS门诊结算接口，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getOrderId());
        this.wrapperHisRemoteService.checkOutSettlement(vo);
        log.info("HIS门诊结算接口调用成功，payRecordId:{}，outTradeNo:{}", payRecord.getId(), payRecord.getOutTradeNo());
        int cnt = this.payRecordMapper.updateHisSyncStatus(payRecord.getId(), SyncStatusEnum.SUCCESS.getValue());
        if (cnt != 1) {
            throw new CustomException("更新订单同步状态失败");
        }
        log.info("门诊同步本地状态更新完成，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getOrderId());
    }

    /**
     * 核酸支付成功后同步 HIS 核酸缴费信息，并回写本地同步状态。
     */
    @Transactional
    public void covidPaySyncHis(Integer payRecordId, String registerId, String registerMZNo) {
        PayRecord payRecord = this.payRecordMapper.selectById(payRecordId);
        log.info("准备同步核酸缴费状态，payRecordId:{}", payRecordId);
        if (payRecord == null || payRecord.getPayState() != 1) {
            throw new CustomException("支付记录存在，或者 不是支付成功状态！");
        }
        CovidTestRecord covidTestRecord = this.covidTestRecordMapper.selectByOrderId(payRecord.getOrderId());
        if (covidTestRecord == null) {
            throw new CustomException("同步失败，门诊缴费不存在");
        }
        Patient patient = this.patientMapper.selectById(payRecord.getPatientId());
        if (patient == null) {
            throw new CustomException("同步失败，就诊人信息不存在！");
        }
        int cnt = this.payRecordMapper.updateHisSyncStatus(payRecord.getId(), SyncStatusEnum.SUCCESS.getValue());
        if (cnt != 1) {
            throw new CustomException("更新订单同步状态失败");
        }
        covidTestRecord.setRegisterId(registerId);
        covidTestRecord.setRegisterMZNo(registerMZNo);
        covidTestRecord.setSyncStatus(SyncStatusEnum.SUCCESS.getValue());
        covidTestRecord.setUpdateBy("system");
        covidTestRecord.setUpdateTime(new Date());
        covidTestRecord.setPayTime(new Date());
        covidTestRecord.setStatus(1);
        covidTestRecord.setPayModel(0);
        this.covidTestRecordMapper.updateById(covidTestRecord);
        log.info("核酸缴费状态同步完成，payRecordId:{}，orderId:{}", payRecord.getId(), payRecord.getOrderId());
    }

    /**
     * 住院支付成功后同步 HIS 住院缴费信息，并回写本地同步状态。
     */
    @Transactional
    public void zyPaySyncHis(Integer payRecordId) {
        PayRecord payRecord = this.payRecordMapper.selectById(payRecordId);
        log.info("准备同步住院缴费到HIS，payRecordId:{}", payRecordId);
        if (payRecord == null || payRecord.getPayState().intValue() != 1) {
            throw new CustomException("支付记录存在，或者 不是支付成功状态！");
        }
        InpatientRecord inpatientRecord = this.inpatientRecordMapper.selectByOrderId(payRecord.getOrderId());
        if (inpatientRecord == null) {
            throw new CustomException("同步失败，住院缴费不存在");
        }
        ReqHisZyPaymentVo vo = new ReqHisZyPaymentVo();
        vo.setZyRegisterId(inpatientRecord.getZyRegisterId());
        vo.setAdmissionNum(inpatientRecord.getAdmissioNum());
        vo.setPayAmt(inpatientRecord.getPayAmount());
        vo.setOrderId(payRecord.getOutTradeNo());
        vo.setPayModel(payRecord.getPayModel() + "");
        vo.setCreateUserID(this.hisConfig.getCreateUserID());
        // 住院押金支付成功后通知HIS入账。
        log.info("调用HIS住院缴费接口，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getOrderId());
        this.wrapperHisRemoteService.zyPayment(vo);
        log.info("HIS住院缴费接口调用成功，payRecordId:{}，outTradeNo:{}", payRecord.getId(), payRecord.getOutTradeNo());
        int cnt = this.payRecordMapper.updateHisSyncStatus(payRecord.getId(), SyncStatusEnum.SUCCESS.getValue());
        if (cnt != 1) {
            throw new CustomException("更新订单同步状态失败");
        }
        inpatientRecord.setSyncStatus(SyncStatusEnum.SUCCESS.getValue());
        inpatientRecord.setUpdateBy("system");
        inpatientRecord.setUpdateTime(new Date());
        this.inpatientRecordMapper.updateById(inpatientRecord);
        log.info("住院同步本地状态更新完成，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getOrderId());
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional(rollbackFor = Exception.class)
    public int autoSyncPayRecordSyncStatus() {
        int cnt = 0;
        List<PayRecord> list = this.payRecordMapper.selectList(new LambdaQueryWrapper<PayRecord>()
                .eq(PayRecord::getPayState, PayStatusEnum.SUCCESS.getValue())
                .eq(PayRecord::getSyncStatus, SyncStatusEnum.INIT.getValue()));
        if (list == null || list.isEmpty()) {
            return 0;
        }
        for (PayRecord payRecord : list) {
            try {
                if (Objects.equals(PayTypeEnum.REG.getValue(), payRecord.getPayType())) {
                    log.info("定时任务同步挂号缴费，payRecordId:{}，outTradeNo:{}", payRecord.getId(), payRecord.getOutTradeNo());
                    registerSyncHis(payRecord.getId());
                    cnt++;
                }
                if (Objects.equals(PayTypeEnum.OUTPATIENT.getValue(), payRecord.getPayType())) {
                    log.info("定时任务同步门诊缴费，payRecordId:{}，outTradeNo:{}", payRecord.getId(), payRecord.getOutTradeNo());
                    OutpatientRecord outpatientRecord = this.outpatientRecordMapper.selectByOrderId(payRecord.getOrderId());
                    if (outpatientRecord != null) {
                        mzPaySyncHis(payRecord.getId());
                        cnt++;
                    }
                }
                if (Objects.equals(PayTypeEnum.INPATIENT.getValue(), payRecord.getPayType())) {
                    log.info("定时任务同步住院缴费，payRecordId:{}，outTradeNo:{}", payRecord.getId(), payRecord.getOutTradeNo());
                    zyPaySyncHis(payRecord.getId());
                    cnt++;
                }
            } catch (Exception ex) {
                log.error("定时任务同步支付记录到HIS异常，payRecordId:{}，outTradeNo:{}，payType:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getPayType(), ex);
            }
        }
        return cnt;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional(rollbackFor = Exception.class)
    public int autoCancelRegisterSyncStatus() {
        int cnt = 0;
        List<RefundRecord> list = this.refundRecordMapper.selectList(new LambdaQueryWrapper<RefundRecord>()
                .eq(RefundRecord::getRefundStatus, PayStatusEnum.SUCCESS.getValue())
                .eq(RefundRecord::getSyncStatus, SyncStatusEnum.INIT.getValue()));
        if (list == null || list.isEmpty()) {
            return 0;
        }
        for (RefundRecord refundRecord : list) {
            try {
                PayRecord payRecord = this.payRecordMapper.selectById(refundRecord.getPayRecordId());
                if (payRecord == null) {
                    log.warn("定时任务同步取消挂号退款跳过，支付记录不存在，refundRecordId:{}，payRecordId:{}", refundRecord.getId(), refundRecord.getPayRecordId());
                    continue;
                }
                if (PayTypeEnum.REG.getValue().equals(payRecord.getPayType())) {
                    log.info("定时任务同步取消挂号退款，refundRecordId:{}，payRecordId:{}，refundTradeNo:{}", refundRecord.getId(), payRecord.getId(), refundRecord.getRefundTradeNo());
                    cancelRegisterSyncHis(refundRecord.getId());
                    this.payRecordService.cancelOrder(payRecord.getOrderId(), false);
                    cnt++;
                }
            } catch (Exception ex) {
                log.error("定时任务同步取消挂号退款到HIS异常，refundRecordId:{}，payRecordId:{}，refundTradeNo:{}", refundRecord.getId(), refundRecord.getPayRecordId(), refundRecord.getRefundTradeNo(), ex);
            }
        }
        return cnt;
    }
}
