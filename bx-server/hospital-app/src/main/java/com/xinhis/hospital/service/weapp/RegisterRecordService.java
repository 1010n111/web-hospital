package com.xinhis.hospital.service.weapp;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.date.DateField;
import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUnit;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.IdUtil;
import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.github.binarywang.wxpay.bean.order.WxPayMpOrderResult;
import com.xinhis.hospital.core.Assert;
import com.xinhis.hospital.core.IntHelper;
import com.xinhis.hospital.core.ServiceException;
import com.xinhis.hospital.enums.PayModelEnum;
import com.xinhis.hospital.enums.PayStatusEnum;
import com.xinhis.hospital.enums.SyncStatusEnum;
import com.xinhis.hospital.enums.WXAPPType;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.feign.HisRemoteService;
import com.xinhis.hospital.mapper.*;
import com.xinhis.hospital.model.*;
import com.xinhis.hospital.model.vo.RegisterRecordListItem;
import com.xinhis.hospital.utils.DictUtils;
import com.xinhis.hospital.vo.ReqHisRegisterRecordVo;
import com.xinhis.hospital.vo.app.PatientVo;
import com.xinhis.hospital.vo.app.PayRecordServiceVO;
import com.xinhis.hospital.vo.app.RegisterRecordControllerVO;
import io.gitee.chemors.secure.ext.annotations.Desensitization;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import javax.annotation.Resource;
import java.math.BigDecimal;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class RegisterRecordService extends ServiceImpl<RegisterRecordMapper, RegisterRecord> {
    private static final Logger log = LoggerFactory.getLogger(RegisterRecordService.class);
    private final ScheduleDetailMapper scheduleDetailMapper;
    private final ScheduleInfoMapper scheduleInfoMapper;
    private final PatientMapper patientMapper;
    private final DoctorMapper doctorMapper;
    private final DepartmentMapper departmentMapper;
    private final HospitalMapper hospitalMapper;
    private final PayRecordService payRecordService;
    private final PayRecordMapper payRecordMapper;
    private final RefundRecordMapper refundRecordMapper;

    @Autowired
    private HisSyncService hisSyncService;

    @Autowired
    private MessageService messageService;

    @Resource
    private PatientService patientService;

    @Value("${hospital.config.register.refund-last-min-time:30}")
    private Integer refundLastMinTime;

    @Autowired
    @Qualifier("com.xinhis.hospital.feign.HisRemoteService")
    private HisRemoteService hisRemoteService;

    public RegisterRecordService(ScheduleDetailMapper scheduleDetailMapper, ScheduleInfoMapper scheduleInfoMapper, PatientMapper patientMapper, DoctorMapper doctorMapper, DepartmentMapper departmentMapper, HospitalMapper hospitalMapper, PayRecordService payRecordService, PayRecordMapper payRecordMapper, RefundRecordMapper refundRecordMapper) {
        this.scheduleDetailMapper = scheduleDetailMapper;
        this.scheduleInfoMapper = scheduleInfoMapper;
        this.patientMapper = patientMapper;
        this.doctorMapper = doctorMapper;
        this.departmentMapper = departmentMapper;
        this.hospitalMapper = hospitalMapper;
        this.payRecordService = payRecordService;
        this.payRecordMapper = payRecordMapper;
        this.refundRecordMapper = refundRecordMapper;
    }

    /**
     * 创建普通挂号记录，需支付时同时生成支付单，免费号直接同步 HIS。
     */
    @Transactional
    public RegisterRecordControllerVO.CreateRes create(Integer userId, String openid, String typeId, RegisterRecordControllerVO.CreateReq dto, String clientIp) {
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.hasLength(openid, "用户openId参数不能为空");
        Assert.hasLength(typeId, "类型参数不能为空");
        Assert.notNull(dto, "参数不能为空");
        Integer scheduleDetailId = dto.getScheduleDetailId();
        Assert.isTrue(IntHelper.nonNull(scheduleDetailId), "挂号时间段ID参数不能为空");
        Integer patientId = dto.getPatientId();
        Assert.isTrue(IntHelper.nonNull(patientId), "就诊人ID参数不能为空");
        ScheduleDetail scheduleDetail = this.scheduleDetailMapper.selectById(scheduleDetailId);
        Assert.notNull(scheduleDetail, "挂号时间段信息未找到");
        Assert.isTrue(scheduleDetail.getStatus().intValue() == 0, "挂号时间段下无号，请重新选择时间段");
        Integer remainNum = scheduleDetail.getRemainNum();
        if (IntHelper.isNull(remainNum) || remainNum.intValue() < 0) {
            remainNum = 0;
        }
        Assert.isTrue(remainNum.intValue() > 0, "挂号时间段下无号，请重新选择时间段");
        Integer scheduleId = scheduleDetail.getScheduleId();
        ScheduleInfo scheduleInfo = this.scheduleInfoMapper.selectById(scheduleId);
        Assert.notNull(scheduleInfo, "医生排班信息未找到");
        Assert.isTrue(scheduleInfo.getStatus().intValue() != 1, "医生排班已经停诊");
        Date beginTime = DateUtil.parse(DateUtil.format(scheduleInfo.getVisitDate(), "yyyy-MM-dd") + " " + DateUtil.format(scheduleDetail.getBeginTime(), DatePattern.NORM_TIME_PATTERN), "yyyy-MM-dd HH:mm:ss");
        Assert.isTrue(DateUtil.offset(beginTime, DateField.MINUTE, 30).compareTo(new Date()) > 0, "挂号失败，距离就诊时间不足30分钟，无法线上挂号");
        Doctor doctor = this.doctorMapper.selectById(scheduleInfo.getDoctorId());
        Assert.notNull(doctor, "医生信息未找到 [根据HIS]");
        Department department = this.departmentMapper.selectById(scheduleInfo.getDeptId());
        Assert.notNull(department, "科室信息未找到");
        Patient patient = this.patientMapper.selectById(patientId);
        Assert.notNull(patient, "就诊人信息未找到");
        Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到[2]");
        Assert.isTrue(patient.getIsDelete().intValue() == 0, "就诊人信息已删除");
        int regCount = this.baseMapper.countByRegisterRecord(doctor.getId(), scheduleInfo.getVisitDate(), patient.getId());
        Assert.isTrue(regCount <= 0, "存在相同时间的医生挂号记录，请先取消后再挂号！");
        BigDecimal regFee = scheduleInfo.getRegFee().add(scheduleInfo.getCheckFee());
        if (Objects.isNull(regFee) || regFee.compareTo(BigDecimal.ZERO) < 0) {
            regFee = BigDecimal.ZERO;
        }
        String orderId = IdUtil.fastSimpleUUID();
        RegisterRecord record = new RegisterRecord();
        record.setUserId(userId);
        record.setPatientId(patientId);
        record.setPatientName(patient.getName());
        record.setPatientCardNo(patient.getCardNo());
        record.setDeptId(department.getId());
        record.setDeptName(department.getDeptName());
        record.setDoctorId(doctor.getId());
        record.setDoctorName(doctor.getDoctorName());
        record.setOrderId(orderId);
        record.setOutTradeNo(orderId);
        record.setRegTypeId(scheduleInfo.getRegTypeId());
        record.setRegTypeName(scheduleInfo.getRegTypeName());
        record.setRegFee(scheduleInfo.getRegFee());
        record.setCheckFee(scheduleInfo.getCheckFee());
        record.setRegDate(new Date());
        record.setVisitDate(scheduleInfo.getVisitDate());
        record.setBeginTime(scheduleDetail.getBeginTime());
        if ("weapp".equals(typeId) || "h5app".equals(typeId)) {
            record.setSource(4);
        } else if ("aliapp".equals(typeId)) {
            record.setSource(5);
        }
        record.setBookingType(2);
        record.setSyncStatus(1);
        record.setCreateBy("");
        record.setCreateTime(new Date());
        record.setUpdateBy("");
        record.setUpdateTime(new Date());
        record.setStatus(0);
        record.setEndTime(scheduleDetail.getEndTime());
        record.setScheduleId(scheduleId);
        record.setScheduleDetailId(scheduleDetailId);
        this.baseMapper.insert(record);
        this.scheduleDetailMapper.updateNumByRegister(scheduleDetail.getId());
        this.scheduleInfoMapper.updateNumByRegister(scheduleInfo.getId());
        if (regFee.compareTo(BigDecimal.ZERO) > 0) {
            if ("weapp".equals(typeId) || "h5app".equals(typeId)) {
                WXAPPType wxappType = "weapp".equals(typeId) ? WXAPPType.WEAPP : WXAPPType.MP;
                PayRecordServiceVO.CreateWithWepayRes wepayRes = this.payRecordService.createWithWepay(openid, userId, patientId, orderId, "挂号费", regFee, 3, clientIp, record.getId(), wxappType, orderId);
                PayRecord pay = wepayRes.getPay();
                WxPayMpOrderResult order = wepayRes.getOrder();
                RegisterRecordControllerVO.CreateRes res = new RegisterRecordControllerVO.CreateRes();
                res.setRequirePayment(true);
                res.setPayRecord(pay);
                res.setWxPayMpOrderResult(order);
                res.setRegisterRecord(record);
                res.setAppId(wepayRes.getAppId());
                return res;
            }
            if ("aliapp".equals(typeId)) {
                Integer payModel = 1;
                if (dto.getIsAliInsurancePay() != null) {
                    payModel = dto.getIsAliInsurancePay() ? 3 : 1;
                }
                PayRecordServiceVO.CreateWithAlipayRes alipayRes = this.payRecordService.createWithAlipay(openid, userId, patientId, orderId, "挂号费", regFee, 3, "", dto.getMedialAuthId(), payModel, record.getId(), orderId);
                RegisterRecordControllerVO.CreateRes res2 = new RegisterRecordControllerVO.CreateRes();
                res2.setRegisterRecord(record);
                res2.setRequirePayment(true);
                RegisterRecordControllerVO.AlipayOrderResult alipayOrderResult = new RegisterRecordControllerVO.AlipayOrderResult();
                alipayOrderResult.setTradeNo(alipayRes.getTradeNo());
                res2.setAlipayOrderResult(alipayOrderResult);
                res2.setPayRecord(alipayRes.getPay());
                return res2;
            }
            throw new ServiceException("未知登陆类型", null);
        }
        if (regFee.compareTo(BigDecimal.ZERO) == 0) {
            Integer payModel2 = PayModelEnum.WXPAY.getValue();
            if ("aliapp".equals(typeId)) {
                payModel2 = PayModelEnum.ALIPAY.getValue();
            }
            record.setOutTradeNo(IdUtil.fastSimpleUUID());
            PayRecord payRecord = this.payRecordService.saveZeroRegisterPayRecord(record, payModel2);
            this.hisSyncService.registerSyncHis(payRecord.getId());
            this.scheduleDetailMapper.updateNumByRegisterPaymentSucceed(scheduleDetail.getId());
            this.baseMapper.updateStateToPaymentSucceed(record.getId());
            RegisterRecordControllerVO.CreateRes res3 = new RegisterRecordControllerVO.CreateRes();
            res3.setRegisterRecord(record);
            log.info("免费挂号已完成，准备发送通知，registerRecordId:{}，userId:{}，patientId:{}", record.getId(), record.getUserId(), record.getPatientId());
            record.setStatus(1);
            this.messageService.registerMsg(payRecord, record);
            return res3;
        }
        return null;
    }

    /**
     * 创建预约挂号记录，免费号完成后直接同步 HIS 并发送通知。
     */
    @Transactional
    public RegisterRecordControllerVO.CreateRes createBooking(Integer userId, String openid, String typeId, RegisterRecordControllerVO.CreateBookingReq dto, String clientIp) {
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.hasLength(openid, "用户openId参数不能为空");
        Assert.hasLength(typeId, "类型参数不能为空");
        Assert.notNull(dto, "参数不能为空");
        Integer scheduleDetailId = dto.getScheduleDetailId();
        Assert.isTrue(IntHelper.nonNull(scheduleDetailId), "挂号时间段ID参数不能为空");
        Integer patientId = dto.getPatientId();
        Assert.isTrue(IntHelper.nonNull(patientId), "就诊人ID参数不能为空");
        ScheduleDetail scheduleDetail = this.scheduleDetailMapper.selectById(scheduleDetailId);
        Assert.notNull(scheduleDetail, "挂号时间段信息未找到");
        Assert.isTrue(scheduleDetail.getStatus().intValue() == 0, "挂号时间段下无号，请重新选择时间段");
        Integer remainNum = scheduleDetail.getRemainNum();
        if (IntHelper.isNull(remainNum) || remainNum.intValue() < 0) {
            remainNum = 0;
        }
        Assert.isTrue(remainNum.intValue() > 0, "挂号时间段下无号，请重新选择时间段");
        Integer scheduleId = scheduleDetail.getScheduleId();
        ScheduleInfo scheduleInfo = this.scheduleInfoMapper.selectById(scheduleId);
        Assert.notNull(scheduleInfo, "医生排班信息未找到");
        Assert.isTrue(scheduleInfo.getStatus().intValue() != 1, "医生排班已经停诊");
        Date beginTime = DateUtil.parse(DateUtil.format(scheduleInfo.getVisitDate(), "yyyy-MM-dd") + " " + DateUtil.format(scheduleDetail.getBeginTime(), DatePattern.NORM_TIME_PATTERN), "yyyy-MM-dd HH:mm:ss");
        Assert.isTrue(DateUtil.offset(beginTime, DateField.MINUTE, 30).compareTo(new Date()) > 0, "挂号失败，距离就诊时间不足30分钟，无法线上挂号");
        Doctor doctor = this.doctorMapper.selectById(scheduleInfo.getDoctorId());
        Assert.notNull(doctor, "医生信息未找到 [根据HIS]");
        Department department = this.departmentMapper.selectById(scheduleInfo.getDeptId());
        Assert.notNull(department, "科室信息未找到");
        Patient patient = this.patientMapper.selectById(patientId);
        Assert.notNull(patient, "就诊人信息未找到");
        Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到[2]");
        Assert.isTrue(patient.getIsDelete().intValue() == 0, "就诊人信息已删除");
        int regCount = this.baseMapper.countByRegisterRecord(doctor.getId(), scheduleInfo.getVisitDate(), patient.getId());
        Assert.isTrue(regCount <= 0, "存在相同时间的医生挂号记录，请先取消后再挂号！");
        BigDecimal regFee = scheduleInfo.getRegFee().add(scheduleInfo.getCheckFee());
        if (Objects.isNull(regFee) || regFee.compareTo(BigDecimal.ZERO) < 0) {
            regFee = BigDecimal.ZERO;
        }
        String orderId = IdUtil.fastSimpleUUID();
        RegisterRecord record = new RegisterRecord();
        record.setUserId(userId);
        record.setPatientId(patientId);
        record.setPatientName(patient.getName());
        record.setDeptId(department.getId());
        record.setDeptName(department.getDeptName());
        record.setDoctorId(doctor.getId());
        record.setDoctorName(doctor.getDoctorName());
        record.setOrderId(orderId);
        record.setOutTradeNo(orderId);
        record.setRegTypeId(scheduleInfo.getRegTypeId());
        record.setRegTypeName(scheduleInfo.getRegTypeName());
        record.setRegFee(scheduleInfo.getRegFee());
        record.setCheckFee(scheduleInfo.getCheckFee());
        record.setRegDate(new Date());
        record.setVisitDate(scheduleInfo.getVisitDate());
        record.setBeginTime(scheduleDetail.getBeginTime());
        if ("weapp".equals(typeId) || "h5app".equals(typeId)) {
            record.setSource(4);
        } else if ("aliapp".equals(typeId)) {
            record.setSource(5);
        }
        record.setBookingType(Integer.valueOf(dto.getBookingType() != null ? dto.getBookingType().intValue() : 1));
        record.setSyncStatus(1);
        record.setCreateBy("");
        record.setCreateTime(new Date());
        record.setUpdateBy("");
        record.setUpdateTime(new Date());
        record.setStatus(0);
        record.setEndTime(scheduleDetail.getEndTime());
        record.setScheduleId(scheduleId);
        record.setScheduleDetailId(scheduleDetailId);
        this.baseMapper.insert(record);
        this.scheduleDetailMapper.updateNumByRegister(scheduleDetail.getId());
        this.scheduleInfoMapper.updateNumByRegister(scheduleInfo.getId());
        if (regFee.compareTo(BigDecimal.ZERO) == 0) {
            Integer payModel = PayModelEnum.WXPAY.getValue();
            if ("aliapp".equals(typeId)) {
                payModel = PayModelEnum.ALIPAY.getValue();
            }
            record.setOutTradeNo(IdUtil.fastSimpleUUID());
            PayRecord payRecord = this.payRecordService.saveZeroRegisterPayRecord(record, payModel);
            this.hisSyncService.bookingRegisterSyncHis(payRecord.getId());
            this.scheduleDetailMapper.updateNumByRegisterPaymentSucceed(scheduleDetail.getId());
            this.baseMapper.updateStateToPaymentSucceed(record.getId());
            RegisterRecordControllerVO.CreateRes res = new RegisterRecordControllerVO.CreateRes();
            res.setRegisterRecord(record);
            log.info("免费预约挂号已完成，准备发送通知，registerRecordId:{}，userId:{}，patientId:{}", record.getId(), record.getUserId(), record.getPatientId());
            record.setStatus(1);
            this.messageService.registerMsg(payRecord, record);
            return res;
        }
        return null;
    }

    /**
     * 用户主动取消挂号，按支付状态决定本地取消、HIS 取消和支付退款流程。
     */
    @Transactional
    public RegisterRecordControllerVO.RepayRes repay(Integer userId, String typeId, Integer registerRecordId, String openid, String clientIp) {
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.notNull(registerRecordId, "ID参数不能为空");
        RegisterRecord registerRecord = this.baseMapper.selectById(registerRecordId);
        Assert.notNull(registerRecord, "ID对应信息未找到");
        Assert.isTrue(registerRecord.getUserId().equals(userId), "ID对应信息未找到[2]");
        Assert.isTrue(registerRecord.getStatus().intValue() == 0, "当前状态无法重新支付");
        Integer scheduleId = registerRecord.getScheduleId();
        Integer scheduleDetailId = registerRecord.getScheduleDetailId();
        ScheduleDetail scheduleDetail = this.scheduleDetailMapper.selectById(scheduleDetailId);
        Assert.notNull(scheduleDetail, "挂号时间段信息未找到");
        ScheduleInfo scheduleInfo = this.scheduleInfoMapper.selectById(scheduleId);
        Assert.notNull(scheduleInfo, "医生排班信息未找到");
        Assert.isTrue(scheduleInfo.getStatus().intValue() != 1, "医生排班已经停诊");
        Date beginTime = DateUtil.parse(DateUtil.format(scheduleInfo.getVisitDate(), "yyyy-MM-dd") + " " + DateUtil.format(scheduleDetail.getBeginTime(), DatePattern.NORM_TIME_PATTERN), "yyyy-MM-dd HH:mm:ss");
        Assert.isTrue(DateUtil.offset(beginTime, DateField.MINUTE, 30).compareTo(new Date()) > 0, "挂号失败，距离就诊时间不足30分钟，无法线上挂号");
        if ("weapp".equals(typeId) || "h5app".equals(typeId)) {
            WXAPPType wxappType = "weapp".equals(typeId) ? WXAPPType.WEAPP : WXAPPType.MP;
            PayRecord payRecord = this.payRecordService.selectByOrderIdAndPayMode(registerRecord.getOrderId(), 0);
            if (this.payRecordService.paymentWxCheck(payRecord, false)) {
                throw new ServiceException("请勿重复支付!", null);
            }
            PayRecordServiceVO.CreateWithWepayRes wepayRes = this.payRecordService.reWithWepay(registerRecordId, openid, clientIp, wxappType);
            PayRecord pay = wepayRes.getPay();
            WxPayMpOrderResult order = wepayRes.getOrder();
            this.baseMapper.updateOutTradeNoById(registerRecordId, pay.getOutTradeNo());
            RegisterRecordControllerVO.RepayRes res = new RegisterRecordControllerVO.RepayRes();
            res.setPayRecord(pay);
            res.setWxPayMpOrderResult(order);
            res.setAppId(wepayRes.getAppId());
            return res;
        }
        if ("aliapp".equals(typeId)) {
            PayRecord payRecord2 = this.payRecordService.selectByOrderIdAndPayMode(registerRecord.getOrderId(), 1);
            if (this.payRecordService.paymentAliCheck(payRecord2).booleanValue()) {
                throw new ServiceException("请勿重复支付!", null);
            }
            PayRecordServiceVO.CreateWithAlipayRes alipayRes = this.payRecordService.reWithAlipay(registerRecordId, openid, clientIp, false);
            RegisterRecordControllerVO.RepayRes res2 = new RegisterRecordControllerVO.RepayRes();
            res2.setPayRecord(alipayRes.getPay());
            RegisterRecordControllerVO.AlipayOrderResult alipayOrderResult = new RegisterRecordControllerVO.AlipayOrderResult();
            alipayOrderResult.setTradeNo(alipayRes.getTradeNo());
            res2.setAlipayOrderResult(alipayOrderResult);
            return res2;
        }
        if ("h5app".equals(typeId)) {
            throw new ServiceException("微信（公众号）支付未实现", null);
        }
        throw new ServiceException("未知登陆类型", null);
    }

    @Desensitization
    public RegisterRecordControllerVO.PreRes pre(Integer userId, Integer scheduleDetailId, Integer patientId) {
        Patient patient;
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.notNull(scheduleDetailId, "预约时间段ID参数不能为空");
        ScheduleDetail scheduleDetail = this.scheduleDetailMapper.selectById(scheduleDetailId);
        Assert.notNull(scheduleDetail, "预约时段信息未找到");
        if (IntHelper.nonNull(patientId)) {
            patient = this.patientMapper.selectById(patientId);
            Assert.notNull(patient, "就诊人信息未找到");
            Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到[2]");
        } else {
            patient = this.patientMapper.selectDefault(userId);
        }
        Integer scheduleId = scheduleDetail.getScheduleId();
        ScheduleInfo scheduleInfo = this.scheduleInfoMapper.selectById(scheduleId);
        Assert.notNull(scheduleInfo, "排班信息未找到");
        Integer doctorId = scheduleInfo.getDoctorId();
        Doctor doctor = this.doctorMapper.selectById(doctorId);
        Assert.notNull(doctor, "医生信息未找到");
        PatientVo patientVo = null;
        if (patient != null) {
            patientVo = new PatientVo();
            BeanUtil.copyProperties(patient, patientVo);
        }
        return RegisterRecordControllerVO.PreRes.builder().doctor(doctor).patient(patientVo).scheduleDetail(scheduleDetail).scheduleInfo(scheduleInfo).build();
    }

    @Desensitization
    public Map<String, Object> list(Integer userId, Date dateFrom, Date dateThru, Integer patientFrom, Integer patientId) {
        Date dateFrom2;
        Date dateThru2;
        Patient patient = null;
        if (IntHelper.isNull(patientId)) {
            patient = this.patientService.selectSuperDefault(userId);
            if (Objects.nonNull(patient)) {
                patientId = patient.getId();
            }
        }
        if (Objects.isNull(patient) && IntHelper.nonNull(patientId)) {
            patient = this.patientService.selectPatientById(patientId);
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
        ReqHisRegisterRecordVo params = new ReqHisRegisterRecordVo();
        params.setBeginDate(DateUtil.format(dateFrom2, DatePattern.PURE_DATE_PATTERN));
        params.setEndDate(DateUtil.format(dateThru2, DatePattern.PURE_DATE_PATTERN));
        params.setCardNo(patient.getCardNo());
        params.setPatientFrom(patientFrom);
        List<RegisterRecordControllerVO.ListItem> localRegisterList = this.baseMapper.selectByList(userId, patientId, null, false);
        List<RegisterRecordListItem> listItems = localRegisterList.stream().map(reg -> {
            RegisterRecordListItem item = new RegisterRecordListItem();
            BeanUtil.copyProperties(reg, item);
            item.setHisRecord(false);
            String patientName = StrUtil.hide(reg.getPatientName(), 0, reg.getPatientName().length() - 1);
            item.setPatientName(patientName);
            item.setRegisterRecord(reg);
            return item;
        }).collect(Collectors.toList());
        List<RegisterRecordControllerVO.ListItem> unpaymentList = this.baseMapper.selectByList(userId, patientId, null, true);
        unpaymentList.forEach(i -> {
            RegisterRecordListItem item = new RegisterRecordListItem();
            item.setHisRecord(false);
            item.setRegisterRecord(i);
            listItems.add(0, item);
        });
        Map<String, Object> rtMap2 = new HashMap<>();
        rtMap2.put("list", listItems);
        rtMap2.put("patient", patient);
        return rtMap2;
    }

    private Integer getRegisterRefundMinTime() {
        String lastTime = DictUtils.getDictValue("refund_last_min_time", "time");
        if (!StringUtils.hasText(lastTime)) {
            return this.refundLastMinTime;
        }
        try {
            return Integer.valueOf(Integer.parseInt(lastTime));
        } catch (Exception e) {
            return this.refundLastMinTime;
        }
    }

    @Transactional
    public void refund(Integer userId, Integer registerRecordId) {
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.notNull(registerRecordId, "ID参数不能为空");
        RegisterRecord registerRecord = this.baseMapper.selectById(registerRecordId);
        log.info("开始取消挂号退款，registerRecordId:{}，userId:{}", registerRecordId, userId);
        Assert.notNull(registerRecord, "ID对应信息未找到");
        Assert.isTrue(registerRecord.getUserId().equals(userId), "ID对应信息未找到[2]");
        String orderId = registerRecord.getOrderId();
        PayRecord payRecord = this.payRecordMapper.selectByOrderId(orderId);
        if (payRecord == null) {
            this.payRecordService.cancelOrder(orderId, true);
            return;
        }
        if (registerRecord.getBookingType().intValue() == 1) {
            this.payRecordService.cancelOrder(orderId, true);
            log.info("预约挂号取消已本地完成，无需调用HIS取消接口，registerRecordId:{}，payRecordId:{}", registerRecord.getId(), payRecord.getId());
            return;
        }
        Date createTime = registerRecord.getVisitDate();
        Date beginTime = registerRecord.getBeginTime();
        if (Objects.nonNull(createTime) && Objects.nonNull(beginTime)) {
            String vdate = DateUtil.format(createTime, "yyyy-MM-dd");
            String vbeginTime = DateUtil.format(beginTime, "HH:mm");
            String dsb = vdate + " " + vbeginTime;
            Integer lastTime = getRegisterRefundMinTime();
            long between = DateUtil.between(DateUtil.parse(dsb, DatePattern.NORM_DATETIME_MINUTE_PATTERN), new Date(), DateUnit.MINUTE);
            Assert.isTrue(((long) lastTime.intValue()) < between, String.format("就诊前%s分钟，无法取消挂号!", lastTime));
        }
        if (payRecord.getPayAmount().compareTo(BigDecimal.ZERO) <= 0) {
            String wxRefundNo = "T" + payRecord.getOutTradeNo();
            String outTradeNo = payRecord.getOutTradeNo();
            RefundRecord refundRecord = new RefundRecord();
            refundRecord.setPayRecordId(payRecord.getId());
            refundRecord.setOutTradeNo(outTradeNo);
            refundRecord.setRefundTradeNo(wxRefundNo);
            refundRecord.setRefundAmount(BigDecimal.ZERO);
            refundRecord.setRefundFee(BigDecimal.ZERO);
            refundRecord.setRefundTime(new Date());
            refundRecord.setRefundStatus(1);
            refundRecord.setSyncStatus(SyncStatusEnum.INIT.getValue());
            refundRecord.setCreateBy("");
            refundRecord.setCreateTime(new Date());
            this.refundRecordMapper.insert(refundRecord);
            this.payRecordService.cancelOrder(orderId, true);
            this.hisSyncService.cancelRegisterSyncHis(refundRecord.getId());
            log.info("零金额挂号取消已本地完成，无需调用HIS取消接口，registerRecordId:{}，payRecordId:{}，refundRecordId:{}", registerRecord.getId(), payRecord.getId(), refundRecord.getId());
            return;
        }
        Integer payModel = payRecord.getPayModel();
        RefundRecord refundRecord2 = this.refundRecordMapper.selectByPayId(payRecord.getId());
        log.info("挂号退款记录查询完成，registerRecordId:{}，payRecordId:{}，refundRecordExists:{}", registerRecord.getId(), payRecord.getId(), refundRecord2 != null);
        Assert.isNull(refundRecord2, "订单已经退款完成/退款中，无法重复操作！");
        if (payModel.intValue() == 0) {
            if (registerRecord.getStatus().intValue() == 1) {
                this.payRecordService.refund(payRecord.getId(), payRecord.getPayAmount());
            } else {
                if (this.payRecordService.paymentWxCheck(payRecord, true, false)) {
                    this.payRecordService.refund(payRecord.getId(), payRecord.getPayAmount());
                }
                this.payRecordService.cancelOrder(orderId, true);
            }
            this.messageService.cancelRegisterMsg(payRecord, registerRecord);
            return;
        }
        if (payModel.intValue() == 1) {
            if (registerRecord.getStatus().intValue() == 1) {
                this.payRecordService.refund(payRecord.getId(), payRecord.getPayAmount());
            } else {
                if (this.payRecordService.paymentAliCheck(payRecord).booleanValue()) {
                    this.payRecordService.refund(payRecord.getId(), payRecord.getPayAmount());
                }
                this.payRecordService.cancelOrder(orderId, true);
            }
            this.messageService.cancelRegisterMsg(payRecord, registerRecord);
            return;
        }
        throw new ServiceException("该支付类型无法通过线上退款，请咨询窗口退款", null);
    }

    @Desensitization
    public RegisterRecordControllerVO.DetailRes detail(Integer userId, Integer registerRecordId) {
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.notNull(registerRecordId, "挂号ID参数不能为空");
        RegisterRecordControllerVO.DetailRes detail = this.baseMapper.selectDetailById(registerRecordId);
        Assert.notNull(detail, "详情内容未找到");
        Assert.isTrue(detail.getUserId().equals(userId), "详情内容未找到");
        return detail;
    }
    @Transactional(rollbackFor = {Exception.class})
    public int autoRelease() {
        int cnt = 0;
        List<RegisterRecord> list = this.baseMapper.getTimeOutRegisterRecordList();
        if (list != null && !list.isEmpty()) {
            for (RegisterRecord record : list) {
                try {
                    timeoutCancel(record);
                } catch (Exception ex) {
                    log.error("自动释放超时挂号记录异常，registerRecordId:{}，scheduleDetailId:{}", record.getId(), record.getScheduleDetailId(), ex);
                }
                cnt++;
            }
        }
        return cnt;
    }

    /**
     * 释放超时未支付挂号占用的号源与挂号记录。
     */
    @Transactional(rollbackFor = {Exception.class})
    public void timeoutCancel(RegisterRecord record) {
        log.info("开始释放超时挂号记录，registerRecordId:{}，scheduleId:{}，scheduleDetailId:{}", record.getId(), record.getScheduleId(), record.getScheduleDetailId());
        Map<String, Object> numMap = this.scheduleDetailMapper.selectLockRemainNum(record.getScheduleDetailId());
        Integer lockNum = Integer.parseInt(numMap.get("lock_num").toString());
        Integer remainNum = Integer.parseInt(numMap.get("remain_num").toString());
        if (this.scheduleDetailMapper.timeoutUnlock(record.getScheduleDetailId(), lockNum) <= 0) {
            throw new CustomException("释放排班详情出现错误！");
        }
        if (this.scheduleInfoMapper.timeoutUnlock(record.getScheduleId(), remainNum) <= 0) {
            throw new CustomException("释放排班信息出现错误！");
        }
        if (this.baseMapper.timeoutCancel(record.getId()) <= 0) {
            throw new CustomException("释放挂号记录出现错误！");
        }
        int payUpdateCount = this.payRecordMapper.closeTimeoutPayRecordByOrderId(record.getOrderId(), PayStatusEnum.CANCEL.getValue());
        if (payUpdateCount <= 0) {
            log.warn("超时挂号未更新到待支付支付记录，registerRecordId:{}，orderId:{}", record.getId(), record.getOrderId());
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public RegisterRecord getRegisterRecordByHisRegisterId(String hisRegisterId) {
        return getOne(new LambdaQueryWrapper<RegisterRecord>().eq(RegisterRecord::getHisRegisterId, hisRegisterId));
    }

    @Transactional(rollbackFor = Exception.class)
    public void updateStateToCancel(Integer id) {
        RegisterRecord registerRecord = getById(id);
        registerRecord.setStatus(3);
        saveOrUpdate(registerRecord);
    }

    public String getNaviInfo(Integer registerId) {
        QueryWrapper<RegisterRecord> queryWrapper = new QueryWrapper<>();
        queryWrapper.lambda().eq(RegisterRecord::getHisRegisterId, registerId);
        List<RegisterRecord> registerRecordList = list(queryWrapper);
        if (registerRecordList != null && registerRecordList.size() > 0) {
            RegisterRecord registerRecord = registerRecordList.get(0);
            Integer deptId = registerRecord.getDeptId();
            if (deptId != null) {
                Department department = this.departmentMapper.selectById(deptId);
                return department.getPosition();
            }
            return "";
        }
        return "";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public PayRecord getRegisterPaymentDetail(Integer registerId) {
        RegisterRecord registerRecord = getById(registerId);
        Assert.notNull(registerRecord, "无法获取挂号信息！");
        String orderId = registerRecord.getOrderId();
        QueryWrapper<PayRecord> queryWrapper = new QueryWrapper<>();
        (queryWrapper.lambda().eq(PayRecord::getOrderId, orderId)).eq(PayRecord::getPayState, 1);
        List<PayRecord> payRecords = this.payRecordService.list(queryWrapper);
        PayRecord payRecord = payRecords.get(0);
        Assert.notNull(payRecords, "无法获取订单支付信息");
        log.info("挂号已支付订单查询完成，payRecordId:{}，payState:{}", payRecord.getId(), payRecord.getPayState());
        return payRecord;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public List<RegisterRecord> getRegisterRecordListByPatientCard(Integer cardType, String cardNo, Date visitDate) {
        QueryWrapper<RegisterRecord> queryWrapper = new QueryWrapper<>();
        ((queryWrapper.lambda().eq(RegisterRecord::getPatientCardType, cardType)).eq(RegisterRecord::getPatientCardNo, cardNo)).eq(visitDate != null, RegisterRecord::getVisitDate, visitDate);
        return list(queryWrapper);
    }
}
