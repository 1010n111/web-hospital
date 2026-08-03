package com.xinhis.hospital.service.weapp;

import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.date.StopWatch;
import cn.hutool.core.util.IdUtil;
import cn.hutool.json.JSONUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.github.binarywang.wxpay.bean.order.WxPayMpOrderResult;
import com.xinhis.hospital.config.alipay.AlipayConfiguration;
import com.xinhis.hospital.core.Assert;
import com.xinhis.hospital.core.IntHelper;
import com.xinhis.hospital.core.ServiceException;
import com.xinhis.hospital.enums.PayStatusEnum;
import com.xinhis.hospital.enums.SyncStatusEnum;
import com.xinhis.hospital.enums.WXAPPType;
import com.xinhis.hospital.feign.WrapperHisRemoteService;
import com.xinhis.hospital.mapper.OutpatientRecordMapper;
import com.xinhis.hospital.mapper.PatientMapper;
import com.xinhis.hospital.model.OutpatientRecord;
import com.xinhis.hospital.model.Patient;
import com.xinhis.hospital.model.PayRecord;
import com.xinhis.hospital.model.RegisterRecord;
import com.xinhis.hospital.model.vo.RespHisMzChargedVoBox;
import com.xinhis.hospital.vo.*;
import com.xinhis.hospital.vo.app.OutpatientRecordControllerVO;
import com.xinhis.hospital.vo.app.PayRecordServiceVO;
import io.gitee.chemors.secure.ext.annotations.Desensitization;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.ClassUtils;

import java.math.BigDecimal;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class OutpatientRecordService extends ServiceImpl<OutpatientRecordMapper, OutpatientRecord> {
    private static final Logger log = LoggerFactory.getLogger(OutpatientRecordService.class);
    private final PayRecordService payRecordService;
    private final WrapperHisRemoteService wrapperHisRemoteService;
    private final PatientMapper patientMapper;

    @Autowired
    private AlipayConfiguration alipayConfiguration;

    @Autowired
    private RegisterRecordService registerRecordService;

    public OutpatientRecordService(PayRecordService payRecordService, WrapperHisRemoteService wrapperHisRemoteService, PatientMapper patientMapper) {
        this.payRecordService = payRecordService;
        this.wrapperHisRemoteService = wrapperHisRemoteService;
        this.patientMapper = patientMapper;
    }

    /**
     * 查询门诊待缴费列表，返回患者信息前由脱敏组件统一处理。
     */
    @Desensitization
    public Map<String, Object> list(Integer userId, Integer patientId) {
        log.info("开始请求诊间支付信息，入参userId={}，patientId={}", userId, patientId);
        StopWatch sw = new StopWatch("OutPatientRecordService#list");
        sw.start();
        Patient patient = null;
        if (IntHelper.isNull(patientId)) {
            patient = this.patientMapper.selectDefault(userId);
            if (Objects.nonNull(patient)) {
                patientId = patient.getId();
            }
        }
        if (Objects.isNull(patient) && IntHelper.nonNull(patientId)) {
            patient = this.patientMapper.selectById(patientId);
            Assert.notNull(patient, "就诊人信息未找到");
            Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到2");
        }
        log.info("门诊待缴费查询就诊人确认，userId:{}，patientId:{}", userId, patientId);
        if (Objects.isNull(patient)) {
            Map<String, Object> rtMap = new HashMap<>();
            rtMap.put("list", new ArrayList());
            rtMap.put("patient", null);
            return rtMap;
        }
        ReqHisMzChargedVo reqHisMzChargedVo = new ReqHisMzChargedVo();
        reqHisMzChargedVo.setCardNo(patient.getCardNo());
        List<RespHisMzChargedVo> respHisMzChargedVos = new ArrayList();
        try {
            respHisMzChargedVos = this.wrapperHisRemoteService.getMZToBeChargedList(reqHisMzChargedVo);
            respHisMzChargedVos.sort((v1, v2) -> {
                Date v1Date = DateUtil.parse(v1.getFeeBillDate(), "yyyy-MM-dd HH:mm:ss");
                Date v2Date = DateUtil.parse(v2.getFeeBillDate(), "yyyy-MM-dd HH:mm:ss");
                return v1Date.getTime() > v2Date.getTime() ? -1 : 0;
            });
        } catch (Exception e) {
            log.error("门诊代缴费记录查询异常！", e);
        }
        Object collect = respHisMzChargedVos.stream().map(item -> {
            RespHisMzChargedVoBox box = new RespHisMzChargedVoBox();
            box.setRespHisMzCharged(item);
            return box;
        }).collect(Collectors.toList());
        Map<String, Object> rtMap2 = new HashMap<>();
        rtMap2.put("list", collect);
        rtMap2.put("patient", patient);
        sw.stop();
        log.info("门诊待缴费查询完成，userId:{}，patientId:{}，记录数:{}，耗时毫秒:{}", userId, patientId, respHisMzChargedVos.size(), sw.getTotalTimeMillis());
        return rtMap2;
    }

    @Desensitization
    public Map<String, Object> paymentList(Integer userId, Integer patientId, Date dateFrom, Date dateThru, Integer patientFrom) {
        Date dateFrom2;
        Date dateThru2;
        Patient patient = null;
        if (IntHelper.isNull(patientId)) {
            patient = this.patientMapper.selectDefault(userId);
            if (Objects.nonNull(patient)) {
                patientId = patient.getId();
            }
        }
        if (Objects.isNull(patient) && IntHelper.nonNull(patientId)) {
            patient = this.patientMapper.selectById(patientId);
            Assert.notNull(patient, "就诊人信息未找到");
            Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到2");
        }
        if (Objects.isNull(patient)) {
            Map<String, Object> rtMap = new HashMap<>();
            rtMap.put("list", new ArrayList());
            rtMap.put("patient", null);
            return rtMap;
        }
        if (Objects.isNull(dateFrom)) {
            dateFrom2 = DateUtil.beginOfDay(new Date());
        } else {
            dateFrom2 = DateUtil.beginOfDay(dateFrom);
        }
        if (Objects.isNull(dateThru)) {
            dateThru2 = DateUtil.endOfDay(new Date());
        } else {
            dateThru2 = DateUtil.endOfDay(dateThru);
        }
        if (Objects.isNull(patientFrom)) {
            patientFrom = 0;
        }
        ReqHisMzYjDetailVo vo = new ReqHisMzYjDetailVo();
        vo.setCardNo(patient.getCardNo());
        vo.setBeginDate(DateUtil.format(dateFrom2, DatePattern.PURE_DATE_PATTERN));
        vo.setEndDate(DateUtil.format(dateThru2, DatePattern.PURE_DATE_PATTERN));
        vo.setPatientFrom(patientFrom.intValue());
        List<RespHisMzYjDetailVo> hisMzYjDetailVos = new ArrayList<>();
        try {
            hisMzYjDetailVos = this.wrapperHisRemoteService.getMZYJDetailList(vo);
        } catch (Exception e) {
            log.error("门诊已缴费记录明细查询异常!", e);
        }
        Map<String, Object> rtMap2 = new HashMap<>();
        rtMap2.put("list", hisMzYjDetailVos);
        rtMap2.put("patient", patient);
        return rtMap2;
    }

    public OutpatientRecordControllerVO.PaymentRes testPayment(Integer userId, String registerId, Integer patientId, String feeFillDate, String ipAddress, String deptName, String doctorName, String typeId, String openid, Boolean isAliInsurancePay, String medialAuthId, String uldLatlnt) {
        Patient patient = JSONUtil.toBean("{\n    \"id\": 244396,\n    \"uuid\": null,\n    \"user_id\": 160809,\n    \"name\": \"马舸帆\",\n    \"card_type\": 1,\n    \"card_no\": \"410482199102180553\",\n    \"mobile\": \"15836958625\",\n    \"marital_status\": 0,\n    \"sex\": 0,\n    \"email\": \"\",\n    \"address\": \"\",\n    \"is_default\": 1,\n    \"is_delete\": 0,\n    \"create_by\": \"用户_1672974356\",\n    \"create_time\": \"6/1/2023 11:06:15\",\n    \"update_by\": \"用户_1672974356\",\n    \"update_time\": \"6/1/2023 11:06:15\"\n  }", Patient.class);
        RegisterRecord registerRecord = JSONUtil.toBean("{\n  \"id\": 44510,\n  \"order_id\": \"7008e18aff4c4a32944f726e724d2c29\",\n  \"user_id\": 160809,\n  \"patient_id\": 244396,\n  \"patient_name\": \"马舸帆\",\n  \"dept_id\": 161,\n  \"dept_name\": \"骨伤二科\",\n  \"doctor_id\": 167,\n  \"doctor_name\": \"郭明宪\",\n  \"schedule_id\": 135183,\n  \"schedule_detail_id\": 656238,\n  \"out_trade_no\": \"cf690e71eb7c4a3595bdd13bacf5626e\",\n  \"reg_type\": 0,\n  \"reg_type_id\": \"da6968c7-60a7-4112-9271-54f2280ebe90\",\n  \"reg_type_name\": \"门诊号\",\n  \"reg_fee\": 0.0,\n  \"reg_date\": \"19/4/2023 09:14:14\",\n  \"visit_date\": \"19/4/2023\",\n  \"begin_time\": \"10:00:00\",\n  \"end_time\": \"11:00:00\",\n  \"source\": 5,\n  \"status\": 1,\n  \"sync_status\": 2,\n  \"his_register_id\": \"39ce957d-b010-480b-8995-ea6b43253265\",\n  \"his_patient_mz_no\": \"20000013\",\n  \"create_by\": \"\",\n  \"create_time\": \"19/4/2023 09:14:14\",\n  \"update_by\": \"system\",\n  \"update_time\": \"19/4/2023 09:13:22\"\n}", RegisterRecord.class);
        Assert.notNull(registerRecord, "挂号记录未找到");
        ReqHisMzChargedDetailVo params = new ReqHisMzChargedDetailVo();
        params.setRegisterId(registerId);
        List<RespHisMzChargedDetailVo> detailList = JSONUtil.toList("[{\"billNo\":\"004370226\",\"billTime\":\"2023-04-19 14:48:14\",\"children\":[{\"feeBillId\":\"32e146c1-55da-40dd-94ec-b31d811c078c\",\"itemId\":\"21c617eb-6116-4254-b47d-ea9bdb083279\",\"itemName\":\"胸、腹水常规检查\",\"itemNum\":\"1.00\",\"itemPrice\":6.00000000,\"itemSpec\":\"\",\"itemTotalFee\":6.00000000,\"itemType\":\"化验费\",\"itemUnit\":\"次\"}],\"famt\":6.00000000,\"feeBillId\":\"32e146c1-55da-40dd-94ec-b31d811c078c\",\"itemTypeCode\":\"52\",\"itemTypeName\":\"检验费用\",\"registerId\":\"39ce957d-b010-480b-8995-ea6b43253265\"},{\"billNo\":\"004367960\",\"billTime\":\"2023-04-19 09:23:14\",\"children\":[{\"feeBillId\":\"8f83fb45-11dc-43f0-b2f6-862862d48ec8\",\"itemId\":\"664515a5-9212-4ebc-a628-8f0e5666607c\",\"itemName\":\"胸、腹水常规检查\",\"itemNum\":\"1.00\",\"itemPrice\":6.00000000,\"itemSpec\":\"\",\"itemTotalFee\":6.00000000,\"itemType\":\"化验费\",\"itemUnit\":\"次\"}],\"famt\":6.00000000,\"feeBillId\":\"8f83fb45-11dc-43f0-b2f6-862862d48ec8\",\"itemTypeCode\":\"52\",\"itemTypeName\":\"检验费用\",\"registerId\":\"39ce957d-b010-480b-8995-ea6b43253265\"}]", RespHisMzChargedDetailVo.class);
        List<OutpatientRecord> outpatientRecords = JSONUtil.toList(ClassUtils.ARRAY_SUFFIX, OutpatientRecord.class);
        boolean unSyncFlag = outpatientRecords.stream().anyMatch(i -> {
            return i.getSyncStatus().intValue() != 2;
        });
        Assert.isTrue(!unSyncFlag, "上次付款内容状态尚未同步，无法进行二次支付，请稍后再试！");
        List<String> paymentFeeBillIds = Arrays.stream(outpatientRecords.stream().map((v0) -> {
            return v0.getFeeBillIds();
        }).collect(Collectors.joining(",")).split(",")).distinct().filter(xva$0 -> {
            return StringUtils.isNoneBlank(xva$0);
        }).collect(Collectors.toList());
        List<RespHisMzChargedDetailVo> waitPaymentDetailVoList = detailList.stream().filter(detail -> {
            return !paymentFeeBillIds.contains(detail.getFeeBillId());
        }).collect(Collectors.toList());
        Assert.notEmpty(waitPaymentDetailVoList, "暂无付款明细记录，请刷新检查！");
        String feeBillIds = waitPaymentDetailVoList.stream().map((v0) -> {
            return v0.getFeeBillId();
        }).collect(Collectors.joining(","));
        BigDecimal payAmount = waitPaymentDetailVoList.stream().map((v0) -> {
            return v0.getFamt();
        }).reduce(BigDecimal.ZERO, (v0, v1) -> {
            return v0.add(v1);
        });
        Assert.isTrue(payAmount.compareTo(BigDecimal.ZERO) > 0, "支付金额不大于0，无法支付");
        String orderId = IdUtil.fastSimpleUUID();
        String outTradeNo = IdUtil.fastSimpleUUID();
        int payModel = 0;
        if ("weapp".equals(typeId) || "h5app".equals(typeId)) {
            payModel = 0;
        } else if ("aliapp".equals(typeId)) {
            if (isAliInsurancePay.booleanValue()) {
                payModel = 3;
            } else {
                payModel = 1;
            }
        }
        OutpatientRecord outpatientRecord = new OutpatientRecord();
        outpatientRecord.setUserId(userId);
        outpatientRecord.setPatientId(patientId);
        outpatientRecord.setOrderId(orderId);
        outpatientRecord.setOutTradeNo(outTradeNo);
        outpatientRecord.setHisRegisterId(registerId);
        outpatientRecord.setHisPatientMzNo(registerRecord.getHisPatientMzNo());
        outpatientRecord.setDeptName(deptName);
        outpatientRecord.setDoctorName(doctorName);
        outpatientRecord.setFeeFillDate(StringUtils.isNoneBlank(feeFillDate) ? DateUtil.parseDate(feeFillDate) : new Date());
        outpatientRecord.setFeeBillIds(feeBillIds);
        outpatientRecord.setPayModel(Integer.valueOf(payModel));
        outpatientRecord.setPayAmount(payAmount);
        outpatientRecord.setPayTime(null);
        outpatientRecord.setStatus(0);
        outpatientRecord.setSyncStatus(SyncStatusEnum.INIT.getValue());
        outpatientRecord.setCreateBy("");
        outpatientRecord.setCreateTime(new Date());
        outpatientRecord.setUpdateBy("");
        outpatientRecord.setUpdateTime(new Date());
        if (isAliInsurancePay.booleanValue()) {
            RespHisMIPreSettlementVo respVo = this.payRecordService.handleMedicalInsurance(patient.getCardNo(), outTradeNo, registerId, feeBillIds, medialAuthId, uldLatlnt, null);
            Assert.notNull(respVo, "医保预计算接口调用失败");
            Assert.isTrue(respVo.getFeeSumamt().compareTo(BigDecimal.ZERO) > 0, "支付金额不大于0，无法支付");
            return null;
        }
        return null;
    }

    /**
     * 创建门诊缴费订单，按终端类型路由到微信或支付宝支付。
     */
    public OutpatientRecordControllerVO.PaymentRes payment(Integer userId, String registerId, Integer patientId, String feeFillDate, String ipAddress, String deptName, String doctorName, String typeId, String openid, Boolean isAliInsurancePay, String medialAuthId, String uldLatlnt) {
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.hasLength(registerId, "缺少参数[registerId]");
        Assert.notNull(patientId, "缺少就诊人参数");
        Patient patient = this.patientMapper.selectById(patientId);
        Assert.notNull(patient, "就诊人信息未找到");
        Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到[2]");
        RegisterRecord registerRecord = this.registerRecordService.getRegisterRecordByHisRegisterId(registerId);
        Assert.notNull(registerRecord, "挂号记录未找到");
        ReqHisMzChargedDetailVo params = new ReqHisMzChargedDetailVo();
        params.setRegisterId(registerId);
        List<RespHisMzChargedDetailVo> detailList = this.wrapperHisRemoteService.getMZToBeChargedDetailList(params);
        List<OutpatientRecord> outpatientRecords = this.baseMapper.selectByPatient(patientId, 1, registerId);
        boolean unSyncFlag = outpatientRecords.stream().anyMatch(i -> {
            return i.getSyncStatus().intValue() != 2;
        });
        Assert.isTrue(!unSyncFlag, "上次付款内容状态尚未同步，无法进行二次支付，请稍后再试！");
        List<String> paymentFeeBillIds = Arrays.stream(outpatientRecords.stream().map((v0) -> {
            return v0.getFeeBillIds();
        }).collect(Collectors.joining(",")).split(",")).distinct().filter(xva$0 -> {
            return StringUtils.isNoneBlank(xva$0);
        }).collect(Collectors.toList());
        List<RespHisMzChargedDetailVo> waitPaymentDetailVoList = detailList.stream().filter(detail -> {
            return !paymentFeeBillIds.contains(detail.getFeeBillId());
        }).collect(Collectors.toList());
        Assert.notEmpty(waitPaymentDetailVoList, "暂无付款明细记录，请刷新检查！");
        String feeBillIds = waitPaymentDetailVoList.stream().map((v0) -> {
            return v0.getFeeBillId();
        }).collect(Collectors.joining(","));
        BigDecimal payAmount = waitPaymentDetailVoList.stream().map((v0) -> {
            return v0.getFamt();
        }).reduce(BigDecimal.ZERO, (v0, v1) -> {
            return v0.add(v1);
        });
        Assert.isTrue(payAmount.compareTo(BigDecimal.ZERO) > 0, "支付金额不大于0，无法支付");
        String orderId = IdUtil.fastSimpleUUID();
        String outTradeNo = IdUtil.fastSimpleUUID();
        int payModel = 0;
        if ("weapp".equals(typeId) || "h5app".equals(typeId)) {
            payModel = 0;
        } else if ("aliapp".equals(typeId)) {
            if (isAliInsurancePay.booleanValue()) {
                payModel = 3;
            } else {
                payModel = 1;
            }
        }
        OutpatientRecord outpatientRecord = new OutpatientRecord();
        outpatientRecord.setUserId(userId);
        outpatientRecord.setPatientId(patientId);
        outpatientRecord.setOrderId(orderId);
        outpatientRecord.setOutTradeNo(outTradeNo);
        outpatientRecord.setHisRegisterId(registerId);
        outpatientRecord.setHisPatientMzNo(registerRecord.getHisPatientMzNo());
        outpatientRecord.setDeptName(deptName);
        outpatientRecord.setDoctorName(doctorName);
        outpatientRecord.setFeeFillDate(StringUtils.isNoneBlank(feeFillDate) ? DateUtil.parseDate(feeFillDate) : new Date());
        outpatientRecord.setFeeBillIds(feeBillIds);
        outpatientRecord.setPayModel(Integer.valueOf(payModel));
        outpatientRecord.setPayAmount(payAmount);
        outpatientRecord.setPayTime(null);
        outpatientRecord.setStatus(0);
        outpatientRecord.setSyncStatus(SyncStatusEnum.INIT.getValue());
        outpatientRecord.setCreateBy("");
        outpatientRecord.setCreateTime(new Date());
        outpatientRecord.setUpdateBy("");
        outpatientRecord.setUpdateTime(new Date());
        RespHisMIPreSettlementVo respVo = null;
        if (isAliInsurancePay.booleanValue()) {
            respVo = this.payRecordService.handleMedicalInsurance(patient.getCardNo(), outTradeNo, registerId, feeBillIds, medialAuthId, uldLatlnt, userId);
            Assert.notNull(respVo, "医保预计算接口调用失败");
            payAmount = respVo.getFeeSumamt();
            Assert.isTrue(payAmount.compareTo(BigDecimal.ZERO) > 0, "支付金额不大于0，无法支付");
        }
        this.baseMapper.insert(outpatientRecord);
        if ("weapp".equals(typeId) || "h5app".equals(typeId)) {
            WXAPPType wxappType = "weapp".equals(typeId) ? WXAPPType.WEAPP : WXAPPType.MP;
            PayRecordServiceVO.CreateWithWepayRes wepayRes = this.payRecordService.createWithWepay(openid, userId, patientId, outpatientRecord.getOrderId(), "门诊缴费", payAmount, 1, ipAddress, outpatientRecord.getId(), wxappType, outTradeNo);
            PayRecord pay = wepayRes.getPay();
            WxPayMpOrderResult order = wepayRes.getOrder();
            OutpatientRecordControllerVO.PaymentRes res = new OutpatientRecordControllerVO.PaymentRes();
            res.setPayRecord(pay);
            res.setWxPayMpOrderResult(order);
            res.setOutpatientRecord(outpatientRecord);
            res.setAppId(wepayRes.getAppId());
            return res;
        }
        if ("aliapp".equals(typeId)) {
            String payOrdId = null;
            if (respVo != null) {
                payOrdId = respVo.getPayOrdId();
            }
            PayRecordServiceVO.CreateWithAlipayRes alipayRes = this.payRecordService.createWithAlipay(openid, userId, patientId, orderId, "门诊缴费", payAmount, 1, payOrdId, medialAuthId, Integer.valueOf(payModel), outpatientRecord.getId(), outTradeNo);
            log.info("开始创建支付宝门诊缴费订单，userId:{}，patientId:{}，outpatientRecordId:{}", userId, patientId, outpatientRecord.getId());
            PayRecord payFinishRecord = alipayRes.getPay();
            if (isAliInsurancePay.booleanValue() && respVo != null) {
                payFinishRecord = this.payRecordService.saveAliCommerceMedicalInfo(payFinishRecord.getId(), respVo);
            }
            OutpatientRecordControllerVO.PaymentRes res2 = new OutpatientRecordControllerVO.PaymentRes();
            res2.setOutpatientRecord(outpatientRecord);
            OutpatientRecordControllerVO.AlipayOrderResult alipayOrderResult = new OutpatientRecordControllerVO.AlipayOrderResult();
            alipayOrderResult.setHospitalName(this.alipayConfiguration.getOrgName());
            alipayOrderResult.setTradeNo(alipayRes.getTradeNo());
            log.info("支付宝门诊缴费支付记录已生成，userId:{}，patientId:{}，outpatientRecordId:{}，payRecordId:{}，payState:{}", userId, patientId, outpatientRecord.getId(), payFinishRecord == null ? null : payFinishRecord.getId(), payFinishRecord == null ? null : payFinishRecord.getPayState());
            alipayOrderResult.setCommerceMedicalResult(payFinishRecord == null ? null : packageCommerceMedicalResult(payFinishRecord, alipayRes.getOrderStr()));
            res2.setAlipayOrderResult(alipayOrderResult);
            res2.setPayRecord(payFinishRecord);
            log.info("支付宝门诊缴费订单创建完成，userId:{}，patientId:{}，outpatientRecordId:{}，payRecordId:{}", userId, patientId, outpatientRecord.getId(), payFinishRecord == null ? null : payFinishRecord.getId());
            return res2;
        }
        throw new ServiceException("未知登陆类型", null);
    }

    private OutpatientRecord mkRecord(Integer userId, String registerId, Integer patientId, String feeFillDate, String deptName, String doctorName, String orderId, String outTradeNo, String hisPatientMzNo, String feeBillIds, String feeBillId, Integer payModel, BigDecimal amount) {
        OutpatientRecord outpatientRecord = new OutpatientRecord();
        outpatientRecord.setUserId(userId);
        outpatientRecord.setPatientId(patientId);
        outpatientRecord.setOrderId(orderId);
        outpatientRecord.setOutTradeNo(outTradeNo);
        outpatientRecord.setHisRegisterId(registerId);
        outpatientRecord.setHisPatientMzNo(hisPatientMzNo);
        outpatientRecord.setDeptName(deptName);
        outpatientRecord.setDoctorName(doctorName);
        outpatientRecord.setFeeFillDate(StringUtils.isNoneBlank(feeFillDate) ? DateUtil.parseDate(feeFillDate) : new Date());
        outpatientRecord.setFeeBillIds(feeBillIds);
        outpatientRecord.setPayModel(payModel);
        outpatientRecord.setPayAmount(amount);
        outpatientRecord.setFeeBillId(feeBillId);
        outpatientRecord.setPayTime(null);
        outpatientRecord.setStatus(0);
        outpatientRecord.setSyncStatus(SyncStatusEnum.INIT.getValue());
        outpatientRecord.setCreateBy("");
        outpatientRecord.setCreateTime(new Date());
        outpatientRecord.setUpdateBy("");
        outpatientRecord.setUpdateTime(new Date());
        return outpatientRecord;
    }

    /**
     * 创建新版门诊缴费订单，复用未支付明细并避免重复缴费。
     */
    @Transactional(rollbackFor = {Exception.class})
    public OutpatientRecordControllerVO.PaymentRes paymentNew(Integer userId, String registerId, Integer patientId, String feeFillDate, String ipAddress, String deptName, String doctorName, String typeId, String openid, Boolean isAliInsurancePay, String medialAuthId, String uldLatlnt) {
        List<RespHisMzChargedDetailVo> noSaveHisDetailList;
        List<OutpatientRecord> noPayCheckRecord;
        PayStatusEnum payStatusEnum;
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.hasLength(registerId, "缺少参数[registerId]");
        Assert.notNull(patientId, "缺少就诊人参数");
        Patient patient = this.patientMapper.selectById(patientId);
        Assert.notNull(patient, "就诊人信息未找到");
        Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到[2]");
        RegisterRecord registerRecord = this.registerRecordService.getRegisterRecordByHisRegisterId(registerId);
        if (registerRecord == null) {
            ReqHisRegisterRecordVo reqHisRegisterRecordVo = new ReqHisRegisterRecordVo();
            reqHisRegisterRecordVo.setCardNo(patient.getCardNo());
            reqHisRegisterRecordVo.setEndDate(DateUtil.format(new Date(), DatePattern.PURE_DATE_PATTERN));
            List<RespHisRegisterRecordVo> registerRecordVoList = this.wrapperHisRemoteService.getRegisterList(reqHisRegisterRecordVo);
            if (registerRecordVoList == null || registerRecordVoList.size() == 0) {
                throw new ServiceException("HIS挂号记录未找到！", null);
            }
            Iterator<RespHisRegisterRecordVo> it = registerRecordVoList.iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                RespHisRegisterRecordVo r = it.next();
                if (r.getHisRegRecordId().equals(registerId)) {
                    registerRecord = new RegisterRecord();
                    registerRecord.setHisPatientMzNo(r.getPatientMZNo());
                    break;
                }
            }
            if (registerRecord == null) {
                throw new ServiceException("HIS挂号记录未找到！", null);
            }
        }
        Assert.notNull(registerRecord, "挂号记录未找到");
        ReqHisMzChargedDetailVo params = new ReqHisMzChargedDetailVo();
        params.setRegisterId(registerId);
        List<RespHisMzChargedDetailVo> detailList = this.wrapperHisRemoteService.getMZToBeChargedDetailList(params);
        String orderId = IdUtil.fastSimpleUUID();
        String outTradeNo = IdUtil.fastSimpleUUID();
        int payModel = 0;
        if ("weapp".equals(typeId) || "h5app".equals(typeId)) {
            payModel = 0;
        } else if ("aliapp".equals(typeId)) {
            if (isAliInsurancePay.booleanValue()) {
                payModel = 3;
            } else {
                payModel = 1;
            }
        }
        Set<String> paymentFeeBillIds = detailList.stream().map((v0) -> {
            return v0.getFeeBillId();
        }).collect(Collectors.toSet());
        Set<String> noPayBillIds = new HashSet<>();
        BigDecimal payAmount = BigDecimal.ZERO;
        List<OutpatientRecord> noPayRecord = this.baseMapper.selectByPatientByBillIds(paymentFeeBillIds.stream().collect(Collectors.toList()));
        if (noPayRecord != null && noPayRecord.size() > 0) {
            orderId = noPayRecord.get(0).getOrderId();
            outTradeNo = noPayRecord.get(0).getOutTradeNo();
            Set<String> dbBillIds = noPayRecord.stream().map((v0) -> {
                return v0.getFeeBillId();
            }).collect(Collectors.toSet());
            Map<String, List<OutpatientRecord>> noPayRecordOutOrderIds = new HashMap<>();
            noPayRecord.forEach(r2 -> {
                if (!noPayRecordOutOrderIds.containsKey(r2.getOutTradeNo())) {
                    noPayRecordOutOrderIds.put(r2.getOutTradeNo(), new ArrayList());
                }
                noPayRecordOutOrderIds.get(r2.getOutTradeNo()).add(r2);
            });
            for (Map.Entry<String, List<OutpatientRecord>> entry : noPayRecordOutOrderIds.entrySet()) {
                if (payModel == 0) {
                    payStatusEnum = this.payRecordService.checkWxPayResult(entry.getKey());
                } else {
                    payStatusEnum = this.payRecordService.checkAliPayResult(entry.getKey());
                }
                if (payStatusEnum.equals(PayStatusEnum.FAIL)) {
                    noPayRecordOutOrderIds.get(entry.getKey()).forEach(r3 -> {
                        noPayBillIds.add(r3.getFeeBillId());
                    });
                }
            }
            if (noPayBillIds.size() == 0) {
                noPayCheckRecord = new ArrayList<>();
            } else {
                noPayCheckRecord = noPayRecord.stream().filter(r4 -> {
                    return noPayBillIds.contains(r4.getFeeBillId());
                }).collect(Collectors.toList());
            }
            noSaveHisDetailList = detailList.stream().filter(d -> {
                return !dbBillIds.contains(d.getFeeBillId());
            }).collect(Collectors.toList());
        } else {
            noSaveHisDetailList = detailList;
            noPayCheckRecord = new ArrayList<>();
        }
        String billIds = paymentFeeBillIds.stream().collect(Collectors.joining(","));
        if (noSaveHisDetailList != null) {
            for (RespHisMzChargedDetailVo rv : noSaveHisDetailList) {
                OutpatientRecord outpatientRecord = mkRecord(userId, registerId, patientId, feeFillDate, deptName, doctorName, orderId, outTradeNo, registerRecord.getHisPatientMzNo(), billIds, rv.getFeeBillId(), Integer.valueOf(payModel), rv.getFamt());
                noPayCheckRecord.add(outpatientRecord);
            }
        }
        if (noPayCheckRecord == null || noPayCheckRecord.size() == 0) {
            throw new ServiceException("没有待缴费数据，如已支付请勿重复付款，稍后可刷新本页面！", null);
        }
        StringBuilder idsBuilder = new StringBuilder();
        for (int i = 0; i < noPayCheckRecord.size(); i++) {
            OutpatientRecord dv = noPayCheckRecord.get(i);
            paymentFeeBillIds.add(dv.getFeeBillId());
            payAmount = payAmount.add(dv.getPayAmount());
            dv.setOutTradeNo(outTradeNo);
            dv.setOrderId(orderId);
            if (i < detailList.size() - 1) {
                idsBuilder.append(dv.getFeeBillId()).append(",");
            } else {
                idsBuilder.append(dv.getFeeBillId());
            }
        }
        String feeBillIds = idsBuilder.toString();
        RespHisMIPreSettlementVo respVo = null;
        if (isAliInsurancePay.booleanValue()) {
            try {
                respVo = this.payRecordService.handleMedicalInsurance(patient.getCardNo(), outTradeNo, registerId, feeBillIds, medialAuthId, uldLatlnt, userId);
                Assert.notNull(respVo, "医保预计算接口调用失败");
                payAmount = respVo.getFeeSumamt();
                Assert.isTrue(payAmount.compareTo(BigDecimal.ZERO) > 0, "支付金额不大于0，无法支付");
            } catch (Exception ex) {
                log.warn("医保预计算接口调用失败!message:{}", ex.getMessage(), ex);
                throw new ServiceException("医保预计算接口调用失败！", null);
            }
        }
        saveOrUpdateBatch(noPayCheckRecord);
        if ("weapp".equals(typeId) || "h5app".equals(typeId)) {
            WXAPPType wxappType = "weapp".equals(typeId) ? WXAPPType.WEAPP : WXAPPType.MP;
            PayRecordServiceVO.CreateWithWepayRes wepayRes = this.payRecordService.createWithWepay(openid, userId, patientId, orderId, "门诊缴费", payAmount, 1, ipAddress, noPayCheckRecord.get(0).getId(), wxappType, outTradeNo);
            PayRecord pay = wepayRes.getPay();
            WxPayMpOrderResult order = wepayRes.getOrder();
            OutpatientRecordControllerVO.PaymentRes res = new OutpatientRecordControllerVO.PaymentRes();
            res.setPayRecord(pay);
            res.setWxPayMpOrderResult(order);
            res.setAppId(wepayRes.getAppId());
            return res;
        }
        if ("aliapp".equals(typeId)) {
            String payOrdId = null;
            if (respVo != null) {
                payOrdId = respVo.getPayOrdId();
            }
            PayRecordServiceVO.CreateWithAlipayRes alipayRes = this.payRecordService.createWithAlipay(openid, userId, patientId, orderId, "门诊缴费", payAmount, 1, payOrdId, medialAuthId, Integer.valueOf(payModel), noPayCheckRecord.get(0).getId(), outTradeNo);
            log.info("开始创建支付宝门诊缴费订单，userId:{}，patientId:{}，记录数:{}", userId, patientId, noPayCheckRecord.size());
            PayRecord payFinishRecord = alipayRes.getPay();
            if (isAliInsurancePay.booleanValue() && respVo != null) {
                payFinishRecord = this.payRecordService.saveAliCommerceMedicalInfo(payFinishRecord.getId(), respVo);
            }
            OutpatientRecordControllerVO.PaymentRes res2 = new OutpatientRecordControllerVO.PaymentRes();
            OutpatientRecordControllerVO.AlipayOrderResult alipayOrderResult = new OutpatientRecordControllerVO.AlipayOrderResult();
            alipayOrderResult.setHospitalName(this.alipayConfiguration.getOrgName());
            alipayOrderResult.setTradeNo(alipayRes.getTradeNo());
            log.info("支付宝门诊缴费支付记录已生成，userId:{}，patientId:{}，记录数:{}，payRecordId:{}，payState:{}", userId, patientId, noPayCheckRecord.size(), payFinishRecord == null ? null : payFinishRecord.getId(), payFinishRecord == null ? null : payFinishRecord.getPayState());
            alipayOrderResult.setCommerceMedicalResult(payFinishRecord == null ? null : packageCommerceMedicalResult(payFinishRecord, alipayRes.getOrderStr()));
            res2.setAlipayOrderResult(alipayOrderResult);
            res2.setPayRecord(payFinishRecord);
            log.info("支付宝门诊缴费订单创建完成，userId:{}，patientId:{}，记录数:{}，payRecordId:{}", userId, patientId, noPayCheckRecord.size(), payFinishRecord == null ? null : payFinishRecord.getId());
            return res2;
        }
        throw new ServiceException("未知登陆类型", null);
    }

    private OutpatientRecordControllerVO.CommerceMedicalResult packageCommerceMedicalResult(PayRecord payRecord, String orderStr) {
        OutpatientRecordControllerVO.CommerceMedicalResult result = new OutpatientRecordControllerVO.CommerceMedicalResult();
        result.setHospitalName(this.alipayConfiguration.getOrgName());
        result.setFeeSumamt(payRecord.getFeeSumamt());
        result.setOwnPayAmt(payRecord.getPayAmount());
        result.setDeposit(payRecord.getDeposit());
        result.setPsnAcctPay(payRecord.getPsnAcctPay());
        result.setFundPay(payRecord.getFundPay());
        result.setOrderStr(orderStr);
        if (payRecord.getFeeSumamt() != null && payRecord.getPayAmount() != null) {
            BigDecimal commMedicalAmt = payRecord.getFeeSumamt().subtract(payRecord.getPayAmount());
            result.setCommMedicalAmt(commMedicalAmt);
        }
        return result;
    }

    public Map<String, Object> detail(String registerId) {
        Assert.notNull(registerId, "ID参数不能为空");
        ReqHisMzChargedDetailVo params = new ReqHisMzChargedDetailVo();
        params.setRegisterId(registerId);
        Object detailList = this.wrapperHisRemoteService.getMZToBeChargedDetailList(params);
        Map<String, Object> rtMap = new HashMap<>();
        rtMap.put("list", detailList);
        return rtMap;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public PayRecord getOutpatientPaymentDetail(String registerId) {
        QueryWrapper<OutpatientRecord> queryWrapper = new QueryWrapper<>();
        (queryWrapper.lambda().eq(OutpatientRecord::getHisRegisterId, registerId)).isNotNull(OutpatientRecord::getPayTime);
        List<OutpatientRecord> recordList = list(queryWrapper);
        if (recordList == null || recordList.size() == 0) {
            log.info("未找到门诊缴费记录，尝试按支付记录ID查询");
            PayRecord payRecord = this.payRecordService.getById(registerId);
            Assert.notNull(payRecord, "无法获取订单支付信息");
            log.info("已支付订单查询完成，payRecordId:{}，payState:{}，payType:{}", payRecord.getId(), payRecord.getPayState(), payRecord.getPayType());
            return payRecord;
        }
        OutpatientRecord outpatientRecord = recordList.get(0);
        String orderId = outpatientRecord.getOrderId();
        QueryWrapper<PayRecord> queryPaymentWrapper = new QueryWrapper<>();
        (queryPaymentWrapper.lambda().eq(PayRecord::getOrderId, orderId)).eq(PayRecord::getPayState, 1);
        List<PayRecord> payRecords = this.payRecordService.list(queryPaymentWrapper);
        PayRecord payRecord2 = payRecords.get(0);
        Assert.notNull(payRecords, "无法获取订单支付信息");
        log.info("门诊已支付订单查询完成，payRecordId:{}，payState:{}，payType:{}", payRecord2.getId(), payRecord2.getPayState(), payRecord2.getPayType());
        return payRecord2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public boolean updateStatusByOuTradeOrderNo(String ouTradeOrderNo, Date payTime) {
        UpdateWrapper<OutpatientRecord> updateWrapper = new UpdateWrapper<>();
        (updateWrapper.lambda().set(OutpatientRecord::getPayTime, payTime).set(OutpatientRecord::getStatus, 1).eq(OutpatientRecord::getStatus, 0)).eq(OutpatientRecord::getOutTradeNo, ouTradeOrderNo);
        return update(updateWrapper);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public boolean updateHisStatusByOutTradeNo(String ouTradeOrderNo) {
        UpdateWrapper<OutpatientRecord> updateWrapper = new UpdateWrapper<>();
        (updateWrapper.lambda().set(OutpatientRecord::getSyncStatus, SyncStatusEnum.SUCCESS.getValue()).eq(OutpatientRecord::getOutTradeNo, ouTradeOrderNo)).eq(OutpatientRecord::getSyncStatus, SyncStatusEnum.INIT.getValue());
        return update(updateWrapper);
    }
}
