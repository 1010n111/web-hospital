package com.xinhis.hospital.service.weapp;

import cn.binarywang.wx.miniapp.api.WxMaService;
import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.math.Money;
import cn.hutool.core.util.IdUtil;
import cn.hutool.core.util.StrUtil;
import cn.hutool.json.JSONObject;
import cn.hutool.json.JSONUtil;
import com.alipay.api.response.AlipayTradeQueryResponse;
import com.alipay.api.response.AlipayTradeRefundResponse;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.github.binarywang.wxpay.bean.notify.WxPayOrderNotifyResult;
import com.github.binarywang.wxpay.bean.notify.WxPayRefundNotifyResult;
import com.github.binarywang.wxpay.bean.order.WxPayMpOrderResult;
import com.github.binarywang.wxpay.bean.request.BaseWxPayRequest;
import com.github.binarywang.wxpay.bean.request.WxPayOrderQueryRequest;
import com.github.binarywang.wxpay.bean.request.WxPayRefundRequest;
import com.github.binarywang.wxpay.bean.request.WxPayUnifiedOrderRequest;
import com.github.binarywang.wxpay.bean.result.WxPayOrderQueryResult;
import com.github.binarywang.wxpay.bean.result.WxPayRefundResult;
import com.github.binarywang.wxpay.constant.WxPayConstants;
import com.github.binarywang.wxpay.exception.WxPayException;
import com.github.binarywang.wxpay.service.impl.WxPayServiceImpl;
import com.xinhis.hospital.config.HisConfig;
import com.xinhis.hospital.core.Assert;
import com.xinhis.hospital.core.IntHelper;
import com.xinhis.hospital.core.ServiceException;
import com.xinhis.hospital.core.StringHelper;
import com.xinhis.hospital.enums.*;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.feign.WrapperHisRemoteService;
import com.xinhis.hospital.mapper.*;
import com.xinhis.hospital.model.*;
import com.xinhis.hospital.service.aliapp.AlipayCommerceMedicalRecordService;
import com.xinhis.hospital.service.aliapp.AlipayCommerceMedicalService;
import com.xinhis.hospital.service.aliapp.dto.FundBillItem;
import com.xinhis.hospital.service.aliapp.dto.PayDTO;
import com.xinhis.hospital.service.aliapp.dto.RefundDTO;
import com.xinhis.hospital.service.aliapp.dto.TradePayDTO;
import com.xinhis.hospital.vo.ReqHisMIPreSettlementVo;
import com.xinhis.hospital.vo.RespHisMIPreSettlementVo;
import com.xinhis.hospital.vo.RespRegistToFeeOutVo;
import com.xinhis.hospital.vo.app.PayRecordServiceVO;
import org.apache.commons.io.IOUtils;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.*;

@Service
public class PayRecordService extends ServiceImpl<PayRecordMapper, PayRecord> {
    private static final Logger log = LoggerFactory.getLogger(PayRecordService.class);
    private final WxMaService wxMaService;
    private final WxPayServiceImpl wxPayService;
    private final WxPayServiceImpl mpPayService;
    private final RegisterRecordMapper registerRecordMapper;
    private final ScheduleDetailMapper scheduleDetailMapper;
    private final ScheduleInfoMapper scheduleInfoMapper;
    private final OutpatientRecordMapper outpatientRecordMapper;
    private final InpatientRecordMapper inpatientRecordMapper;
    private final InpatientInfoMapper inpatientInfoMapper;
    private final WrapperHisRemoteService wrapperHisRemoteService;
    private final RefundRecordMapper refundRecordMapper;
    private final PatientMapper patientMapper;
    private final DoctorMapper doctorMapper;
    private final UserMapper userMapper;
    @Value("${weixin.pay.callbackDomain}")
    private String wepayCallbackDomain;
    @Resource
    private OutpatientRecordService outpatientRecordService;
    @Resource
    private CovidTestRecordMapper covidTestRecordMapper;
    @Resource
    private HisConfig hisConfig;

    @Resource
    private AlipayCommerceMedicalRecordService alipayCommerceMedicalRecordService;

    @Resource
    private AlipayCommerceMedicalService alipayCommerceMedicalService;

    @Resource
    private TestCovid19Service testCovid19Service;

    @Autowired
    private HisSyncService hisSyncService;

    @Autowired
    private MessageService messageService;

    @Resource
    private RegisterRecordService registerRecordService;

    public PayRecordService(WxMaService wxMaService, RegisterRecordMapper registerRecordMapper, ScheduleDetailMapper scheduleDetailMapper, ScheduleInfoMapper scheduleInfoMapper, OutpatientRecordMapper outpatientRecordMapper, InpatientRecordMapper inpatientRecordMapper, @Qualifier("wxPayService") WxPayServiceImpl wxPayService, @Qualifier("mpPayService") WxPayServiceImpl mpPayService, InpatientInfoMapper inpatientInfoMapper, WrapperHisRemoteService wrapperHisRemoteService, RefundRecordMapper refundRecordMapper, PatientMapper patientMapper, DoctorMapper doctorMapper, UserMapper userMapper) {
        this.wxMaService = wxMaService;
        this.wxPayService = wxPayService;
        this.mpPayService = mpPayService;
        this.registerRecordMapper = registerRecordMapper;
        this.scheduleDetailMapper = scheduleDetailMapper;
        this.scheduleInfoMapper = scheduleInfoMapper;
        this.outpatientRecordMapper = outpatientRecordMapper;
        this.inpatientRecordMapper = inpatientRecordMapper;
        this.inpatientInfoMapper = inpatientInfoMapper;
        this.wrapperHisRemoteService = wrapperHisRemoteService;
        this.refundRecordMapper = refundRecordMapper;
        this.patientMapper = patientMapper;
        this.doctorMapper = doctorMapper;
        this.userMapper = userMapper;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 创建微信支付单并返回前端拉起参数。
     */
    @Transactional
    public PayRecordServiceVO.CreateWithWepayRes createWithWepay(String openId, Integer userId, Integer patientId, String orderId, String title, BigDecimal amount, Integer payType, String clientIp, Integer serviceTypeTargetId, WXAPPType wxappType, String outTradeNo) {
        String appId;
        String mid;
        PayRecord pay = this.baseMapper.selectOne(new QueryWrapper<PayRecord>().lambda()
                .eq(PayRecord::getOrderId, orderId)
                .eq(PayRecord::getOutTradeNo, outTradeNo));
        if (null == pay) {
            pay = new PayRecord();
            pay.setUserId(userId);
            pay.setPatientId(patientId);
            pay.setOrderId(orderId);
            pay.setOutTradeNo(outTradeNo);
            pay.setPayTitle(title);
            pay.setPayAmount(amount);
            pay.setPayTime(new Date());
            pay.setPayState(0);
            pay.setPayType(payType);
            pay.setPayModel(0);
            pay.setAgtOrdNum("");
            pay.setSyncStatus(1);
            pay.setCreateBy("");
            pay.setCreateTime(new Date());
            pay.setUpdateBy("");
            pay.setUpdateTime(new Date());
            this.baseMapper.insert(pay);
        }
        try {
            String body = StringUtils.defaultString(title, "就诊缴费");
            if (body.length() > 60) {
                body = body.substring(0, 60);
            }
            Map<String, Object> attachMap = new HashMap<>();
            attachMap.put("payRecordId", pay.getId());
            attachMap.put("serviceTypeTargetId", serviceTypeTargetId);
            ObjectMapper jsonMapper = new ObjectMapper();
            String attach = jsonMapper.writeValueAsString(attachMap);
            WxPayUnifiedOrderRequest request = WxPayUnifiedOrderRequest.newBuilder().body(body).outTradeNo(outTradeNo).feeType(Money.DEFAULT_CURRENCY_CODE).totalFee(BaseWxPayRequest.yuanToFen(amount.setScale(2, RoundingMode.HALF_UP).toString())).spbillCreateIp(clientIp).tradeType(WxPayConstants.TradeType.JSAPI).openid(openId).notifyUrl(String.format("%s/api/pay_record/payment_wx_callback", this.wepayCallbackDomain)).attach(attach).build();
            request.setSignType("MD5");
            WxPayMpOrderResult order = null;
            if (WXAPPType.MP.equals(wxappType)) {
                appId = this.mpPayService.getConfig().getAppId();
                mid = this.mpPayService.getConfig().getMchId();
            } else {
                appId = this.wxPayService.getConfig().getAppId();
                mid = this.wxPayService.getConfig().getMchId();
            }
            request.setAppid(appId);
            request.setMchId(mid);
            log.info("开始创建微信支付单，payRecordId:{}，outTradeNo:{}，orderId:{}，payType:{}，wxappType:{}", pay.getId(), outTradeNo, orderId, payType, wxappType);
            if (!amount.equals(new BigDecimal(0).setScale(2, RoundingMode.HALF_UP))) {
                order = WXAPPType.MP.equals(wxappType) ? (WxPayMpOrderResult) this.mpPayService.createOrder(request) : (WxPayMpOrderResult) this.wxPayService.createOrder(request);
                log.info("微信支付单创建成功，payRecordId:{}，outTradeNo:{}，orderId:{}，wxappType:{}", pay.getId(), outTradeNo, orderId, wxappType);
            } else {
                log.info("微信支付单为零元订单，跳过微信下单，payRecordId:{}，outTradeNo:{}，orderId:{}", pay.getId(), outTradeNo, orderId);
            }
            return PayRecordServiceVO.CreateWithWepayRes.builder().pay(pay).appId(appId).order(order).build();
        } catch (Exception e) {
            log.error("微信下单失败异常，payRecordId:{}，outTradeNo:{}，orderId:{}", pay.getId(), outTradeNo, orderId, e);
            throw ServiceException.newInstance("微信下单失败，请重试！", e);
        }
    }

    @Transactional
    public void paymentWxCallback(HttpServletRequest request) {
        // 微信支付回调入口直接读取原始 XML，解析后只保留必要业务字段。
        Integer payRecordId = null;
        String outTradeNo = null;
        try {
            String xmlResult = IOUtils.toString(request.getInputStream(), request.getCharacterEncoding());
            if (StringUtils.isBlank(xmlResult)) {
                throw ServiceException.newInstance("XML内容不能为空", null);
            }
            WxPayOrderNotifyResult notifyResult = this.wxPayService.parseOrderNotifyResult(xmlResult);
            if (!PayStatusEnum.SUCCESS.toString().equals(notifyResult.getResultCode())) {
                throw new CustomException("支付结果结果不是成功状态。");
            }
            String attachJSON = notifyResult.getAttach();
            Assert.hasLength(attachJSON, "ATTACH内容不能为空");
            ObjectMapper jsonMapper = new ObjectMapper();
            Map<String, Object> attach = jsonMapper.readValue(attachJSON, new TypeReference<Map<String, Object>>() { // from class: com.xinhis.hospital.service.weapp.PayRecordService.1
            });
            Integer serviceTypeTargetId = StringHelper.toInteger(Objects.nonNull(attach.get("serviceTypeTargetId")) ? attach.get("serviceTypeTargetId").toString() : null);
            payRecordId = StringHelper.toInteger(Objects.nonNull(attach.get("payRecordId")) ? attach.get("payRecordId").toString() : null);
            outTradeNo = notifyResult.getOutTradeNo();
            String transactionId = notifyResult.getTransactionId();
            String timeEnd = notifyResult.getTimeEnd();
            Date paymentSucceedDate = new SimpleDateFormat(DatePattern.PURE_DATETIME_PATTERN).parse(timeEnd);
            log.info("收到微信支付成功回调，payRecordId:{}，outTradeNo:{}", payRecordId, notifyResult.getOutTradeNo());
            paymentCallbackHandle("WEPAY", payRecordId, transactionId, paymentSucceedDate, serviceTypeTargetId, notifyResult.getOutTradeNo());
        } catch (ServiceException e) {
            log.error("微信支付回调业务异常，payRecordId:{}，outTradeNo:{}", payRecordId, outTradeNo, e);
            throw e;
        } catch (Exception e2) {
            log.error("微信支付回调处理异常，payRecordId:{}，outTradeNo:{}", payRecordId, outTradeNo, e2);
            throw new ServiceException("支付回调出现错误", e2);
        }
    }

    /**
     * 处理微信/支付宝支付成功回调，完成本地状态更新并触发 HIS 同步。
     */
    @Transactional
    public void paymentCallbackHandle(String typeId, Integer payRecordId, String transactionId, Date paymentSucceedDate, Integer serviceTypeTargetId) {
        paymentCallbackHandle(typeId, payRecordId, transactionId, paymentSucceedDate, serviceTypeTargetId, null);
    }

    @Transactional
    public void paymentCallbackHandle(String typeId, Integer payRecordId, String transactionId, Date paymentSucceedDate, Integer serviceTypeTargetId, String outTradeOrderId) {
        Assert.isTrue(IntHelper.nonNull(payRecordId), "支付记录ID参数不能为空");
        PayRecord payRecord = this.baseMapper.selectById(payRecordId);
        Assert.notNull(payRecord, "支付记录信息未找到");
        log.info("开始处理支付成功回调，typeId:{}，payRecordId:{}，outTradeNo:{}，orderId:{}，payType:{}", typeId, payRecordId, payRecord.getOutTradeNo(), payRecord.getOrderId(), payRecord.getPayType());
        Integer payState = payRecord.getPayState();
        if (payState.intValue() == 1 || payState.intValue() == 3) {
            log.warn("支付成功回调跳过，订单状态已处理，payRecordId:{}，payState:{}", payRecordId, payState);
            return;
        }
        if (Objects.isNull(paymentSucceedDate)) {
            paymentSucceedDate = new Date();
        }
        int ret = this.baseMapper.updateToPaymentSucceed(payRecordId, transactionId, paymentSucceedDate);
        if (ret <= 0) {
            log.warn("支付成功回调更新支付状态失败，payRecordId:{}，outTradeNo:{}", payRecordId, payRecord.getOutTradeNo());
            return;
        }
        if (PayTypeEnum.OUTPATIENT.getValue().equals(payRecord.getPayType())) {
            OutpatientRecord outpatientRecord = this.outpatientRecordService.getById(serviceTypeTargetId);
            boolean updateRet = this.outpatientRecordService.updateStatusByOuTradeOrderNo(payRecord.getOutTradeNo(), paymentSucceedDate);
            if (!updateRet) {
                log.error("支付回调更新门诊记录失败！outTradeOrderNo{}", payRecord.getOutTradeNo());
                Assert.notNull(payRecord, "支付记录信息未找到");
            }
            if (Objects.nonNull(outpatientRecord)) {
                log.info("门诊支付本地状态更新完成，准备同步HIS，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecordId, payRecord.getOutTradeNo(), payRecord.getOrderId());
                this.hisSyncService.mzPaySyncHis(payRecordId);
                boolean updateHisStatusRet = this.outpatientRecordService.updateHisStatusByOutTradeNo(payRecord.getOutTradeNo());
                if (!updateHisStatusRet) {
                    log.error("更新同步his状态失败！outTradeOrderNo{}", payRecord.getOutTradeNo());
                }
                this.messageService.opPayMsg(outpatientRecord);
            } else {
                CovidTestRecord covidTestRecord = this.covidTestRecordMapper.selectById(serviceTypeTargetId);
                if (Objects.nonNull(covidTestRecord)) {
                    Integer patientId = covidTestRecord.getPatientId();
                    Patient patient = this.patientMapper.selectById(patientId);
                    RespRegistToFeeOutVo respRegistToFeeOutVo = this.testCovid19Service.registCovid19(patient, covidTestRecord.getPrice(), covidTestRecord.getItemId(), covidTestRecord.getFeeItemId(), covidTestRecord.getOrderId());
                    if (respRegistToFeeOutVo != null) {
                        log.info("核酸支付本地状态更新完成，准备同步HIS，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecordId, payRecord.getOutTradeNo(), payRecord.getOrderId());
                        this.hisSyncService.covidPaySyncHis(payRecordId, respRegistToFeeOutVo.getRegisterId(), respRegistToFeeOutVo.getPatientMZNo());
                    }
                }
            }
        }
        if (PayTypeEnum.INPATIENT.getValue().equals(payRecord.getPayType())) {
            log.info("住院支付本地状态更新完成，准备同步HIS，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecordId, payRecord.getOutTradeNo(), payRecord.getOrderId());
            this.hisSyncService.zyPaySyncHis(payRecordId);
            InpatientRecord inpatientRecord = this.inpatientRecordMapper.selectById(serviceTypeTargetId);
            if (Objects.nonNull(inpatientRecord)) {
                this.messageService.hosPayMsg(inpatientRecord);
            }
        }
        if (PayTypeEnum.REG.getValue().equals(payRecord.getPayType())) {
            RegisterRecord registerRecord = this.registerRecordMapper.selectById(serviceTypeTargetId);
            Assert.notNull(registerRecord, "挂号记录信息未找到");
            this.registerRecordMapper.updateStateToPaymentSucceed(registerRecord.getId());
            Integer scheduleDetailId = registerRecord.getScheduleDetailId();
            this.scheduleDetailMapper.updateNumByRegisterPaymentSucceed(scheduleDetailId);
            log.info("挂号支付本地状态更新完成，准备同步HIS，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecordId, payRecord.getOutTradeNo(), payRecord.getOrderId());
            this.hisSyncService.registerSyncHis(payRecordId);
            this.messageService.registerMsg(payRecord, registerRecord);
        }
        log.info("支付成功回调处理完成，typeId:{}，payRecordId:{}，outTradeNo:{}，orderId:{}", typeId, payRecordId, payRecord.getOutTradeNo(), payRecord.getOrderId());
    }

    @Transactional
    public boolean paymentWxCheck(Integer payRecordId) {
        if (IntHelper.isNull(payRecordId)) {
            return true;
        }
        PayRecord payRecord = this.baseMapper.selectById(payRecordId);
        return paymentWxCheck(payRecord, false);
    }

    @Transactional
    public boolean paymentWxCheck(PayRecord payRecord, boolean isCancel) {
        return paymentWxCheck(payRecord, isCancel, true);
    }

    /**
     * 轮询微信订单状态，用于支付结果补偿和撤单前确认。
     */
    @Transactional
    public boolean paymentWxCheck(PayRecord payRecord, boolean isCancel, boolean isHandel) {
        if (!payRecord.getPayState().equals(0) || payRecord.getPayModel().intValue() != 0) {
            return true;
        }
        String wxOrderNo = payRecord.getOutTradeNo();
        log.info("开始查询微信订单状态，payRecordId:{}，outTradeNo:{}，isCancel:{}，isHandel:{}", payRecord.getId(), wxOrderNo, Boolean.valueOf(isCancel), Boolean.valueOf(isHandel));
        WxPayOrderQueryRequest wxPayOrderQueryRequest = WxPayOrderQueryRequest.newBuilder().outTradeNo(wxOrderNo).build();
        try {
            WxPayOrderQueryResult wxPayOrderQueryResult = this.wxPayService.queryOrder(wxPayOrderQueryRequest);
            String tradeState = wxPayOrderQueryResult.getTradeState();
            log.info("微信订单状态查询完成，payRecordId:{}，outTradeNo:{}，tradeState:{}", payRecord.getId(), wxOrderNo, tradeState);
            if ("SUCCESS".equals(wxPayOrderQueryResult.getResultCode())) {
                if ("SUCCESS".equals(tradeState)) {
                    if (!isHandel) {
                        return true;
                    }
                    String transactionId = wxPayOrderQueryResult.getTransactionId();
                    String timeEnd = wxPayOrderQueryResult.getTimeEnd();
                    Date paymentSucceedDate = new SimpleDateFormat(DatePattern.PURE_DATETIME_PATTERN).parse(timeEnd);
                    String attachJSON = wxPayOrderQueryResult.getAttach();
                    ObjectMapper jsonMapper = new ObjectMapper();
                    Map<String, Object> attach = jsonMapper.readValue(attachJSON, new TypeReference<Map<String, Object>>() { // from class: com.xinhis.hospital.service.weapp.PayRecordService.2
                    });
                    Integer serviceTypeTargetId = StringHelper.toInteger(Objects.nonNull(attach.get("serviceTypeTargetId")) ? attach.get("serviceTypeTargetId").toString() : null);
                    log.info("微信轮询确认支付成功，准备触发回调处理，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecord.getId(), wxOrderNo, payRecord.getOrderId());
                    paymentCallbackHandle("WEPAY", payRecord.getId(), transactionId, paymentSucceedDate, serviceTypeTargetId);
                    return true;
                }
                if (WxPayConstants.WxpayTradeStatus.NOTPAY.equals(tradeState) || WxPayConstants.WxpayTradeStatus.CLOSED.equals(tradeState) || WxPayConstants.WxpayTradeStatus.REVOKED.equals(tradeState) || WxPayConstants.WxpayTradeStatus.PAY_ERROR.equals(tradeState)) {
                    if (isCancel) {
                        log.warn("微信订单状态不可继续支付，准备取消本地订单，payRecordId:{}，outTradeNo:{}，tradeState:{}", payRecord.getId(), wxOrderNo, tradeState);
                        paymentCancel(payRecord.getId(), true);
                        return false;
                    }
                    return false;
                }
                if ("REFUND".equals(tradeState)) {
                    return true;
                }
                if (WxPayConstants.WxpayTradeStatus.USER_PAYING.equals(tradeState) || "ACCEPT".equals(tradeState)) {
                    return false;
                }
                throw ServiceException.newInstance("检查订单状态出现异常[未知的状态码（tradeState）]", null);
            }
            throw ServiceException.newInstance("检查订单状态出现异常[调用微信服务失败]", null);
        } catch (Exception e) {
            log.error("调用微信查询订单出现异常，payRecordId:{}，outTradeNo:{}", payRecord.getId(), wxOrderNo, e);
            throw ServiceException.newInstance("调用微信查询订单出现异常", e);
        }
    }

    public PayStatusEnum checkWxPayResult(String wxOrderNo) {
        WxPayOrderQueryRequest wxPayOrderQueryRequest = WxPayOrderQueryRequest.newBuilder().outTradeNo(wxOrderNo).build();
        try {
            WxPayOrderQueryResult wxPayOrderQueryResult = this.wxPayService.queryOrder(wxPayOrderQueryRequest);
            if ("SUCCESS".equals(wxPayOrderQueryResult.getResultCode())) {
                String tradeState = wxPayOrderQueryResult.getTradeState();
                log.info("微信订单状态查询完成，outTradeNo:{}，tradeState:{}", wxOrderNo, tradeState);
                switch (tradeState) {
                    case "SUCCESS":
                        return PayStatusEnum.SUCCESS;
                    case "USERPAYING":
                    case "ACCEPT":
                        return PayStatusEnum.INIT;
                    case "REFUND":
                        return PayStatusEnum.REFUND;
                    default:
                        return PayStatusEnum.FAIL;
                }
            }
            throw ServiceException.newInstance("调用微信查询订单出现异常", new RuntimeException());
        } catch (WxPayException we) {
            if ("SUCCESS".equals(we.getReturnCode()) && "ORDERNOTEXIST".equals(we.getErrCode())) {
                log.warn("微信订单不存在，outTradeNo:{}", wxOrderNo);
                return PayStatusEnum.FAIL;
            }
            log.error("调用微信查询订单返回异常，outTradeNo:{}", wxOrderNo, we);
            throw ServiceException.newInstance("调用微信查询订单出现异常", null);
        } catch (Exception e) {
            log.error("调用微信查询订单出现异常，outTradeNo:{}", wxOrderNo, e);
            throw ServiceException.newInstance("调用微信查询订单出现异常", e);
        }
    }

    /**
     * 取消本地支付订单并回收号源/库存。
     */
    @Transactional
    public void paymentCancel(Integer payRecordId, boolean updateLockNum) {
        Assert.notNull(payRecordId, "支付记录ID参数不能为空");
        PayRecord payRecord = this.baseMapper.selectById(payRecordId);
        Assert.notNull(payRecord, "支付记录信息未找到");
        log.info("开始取消支付订单，payRecordId:{}，outTradeNo:{}，orderId:{}，payType:{}", payRecordId, payRecord.getOutTradeNo(), payRecord.getOrderId(), payRecord.getPayType());
        if (payRecord.getPayState().intValue() == 2) {
            log.info("支付订单已取消，直接跳过，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecordId, payRecord.getOutTradeNo(), payRecord.getOrderId());
            return;
        }
        Assert.isTrue(payRecord.getPayState().intValue() == 0, "当前支付记录信息状态无法取消");
        this.baseMapper.updatePayStateToCancel(payRecordId);
        if (payRecord.getPayType().intValue() == 3) {
            RegisterRecord registerRecord = this.registerRecordMapper.selectByOrderId(payRecord.getOrderId());
            Assert.notNull(registerRecord, "挂号记录信息未找到");
            this.registerRecordService.updateStateToCancel(registerRecord.getId());
            Integer scheduleId = registerRecord.getScheduleId();
            Integer scheduleDetailId = registerRecord.getScheduleDetailId();
            this.scheduleInfoMapper.updateNumByRegisterCancel(scheduleId);
            this.scheduleDetailMapper.updateNumByRegisterCancel(scheduleDetailId, updateLockNum);
        }
        log.info("支付订单取消完成，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecordId, payRecord.getOutTradeNo(), payRecord.getOrderId());
    }

    @Transactional
    public PayRecordServiceVO.CreateWithWepayRes reWithWepay(Integer registerRecordId, String openId, String clientIp, WXAPPType wxappType) {
        String appId;
        RegisterRecord registerRecord = this.registerRecordMapper.selectById(registerRecordId);
        String orderId = registerRecord.getOrderId();
        PayRecord payRecord = this.baseMapper.selectByOrderId(orderId);
        Assert.notNull(payRecord, "支付信息未找到");
        BigDecimal amount = payRecord.getPayAmount();
        String title = payRecord.getPayTitle();
        String wxOrderNo = UUID.randomUUID().toString().replaceAll("-", "");
        this.baseMapper.updateOutTradeNo(payRecord.getId(), wxOrderNo);
        payRecord.setOutTradeNo(wxOrderNo);
        try {
            String body = StringUtils.defaultString(title, "就诊缴费");
            if (body.length() > 60) {
                body = body.substring(0, 60);
            }
            Map<String, Object> attachMap = new HashMap<>();
            attachMap.put("payRecordId", payRecord.getId());
            attachMap.put("serviceTypeTargetId", registerRecordId);
            ObjectMapper jsonMapper = new ObjectMapper();
            String attach = jsonMapper.writeValueAsString(attachMap);
            WxPayUnifiedOrderRequest request = WxPayUnifiedOrderRequest.newBuilder().body(body).outTradeNo(wxOrderNo).feeType(Money.DEFAULT_CURRENCY_CODE).totalFee(BaseWxPayRequest.yuanToFen(amount.setScale(2, RoundingMode.HALF_UP).toString())).spbillCreateIp(clientIp).tradeType(WxPayConstants.TradeType.JSAPI).openid(openId).notifyUrl(String.format("%s/api/pay_record/payment_wx_callback", this.wepayCallbackDomain)).attach(attach).build();
            request.setSignType("MD5");
            WxPayMpOrderResult order = WXAPPType.MP.equals(wxappType) ? (WxPayMpOrderResult) this.mpPayService.createOrder(request) : (WxPayMpOrderResult) this.wxPayService.createOrder(request);
            if (WXAPPType.MP.equals(wxappType)) {
                appId = this.mpPayService.getConfig().getAppId();
            } else {
                appId = this.wxPayService.getConfig().getAppId();
            }
            return PayRecordServiceVO.CreateWithWepayRes.builder().pay(payRecord).order(order).appId(appId).build();
        } catch (Exception e) {
            log.error("微信重新下单失败，payRecordId:{}，outTradeNo:{}", payRecord.getId(), wxOrderNo, e);
            throw ServiceException.newInstance("微信下单失败，请重试！", e);
        }
    }

    @Transactional
    public void cancelOrder(String orderId, boolean updateLockNum) {
        RegisterRecord registerRecord = this.registerRecordMapper.selectByOrderId(orderId);
        this.registerRecordService.updateStateToCancel(registerRecord.getId());
        Integer scheduleDetailId = registerRecord.getScheduleDetailId();
        Integer scheduleId = registerRecord.getScheduleId();
        int ret = this.scheduleDetailMapper.updateNumByRegisterCancel(scheduleDetailId, updateLockNum);
        if (ret > 0) {
            this.scheduleInfoMapper.updateNumByRegisterCancel(scheduleId);
        }
    }

    /**
     * 发起退款，按支付方式路由到微信或支付宝，并在零元退款时仅做本地回退。
     */
    @Transactional
    public String refund(Integer id, BigDecimal refundAmt) {
        Map<String, String> refundResult;
        Assert.isTrue(IntHelper.nonNull(id), "支付记录ID参数不能为空");
        PayRecord payRecord = this.baseMapper.selectById(id);
        Assert.notNull(payRecord, "支付记录信息未找到");
        String wxRefundNo = "T" + payRecord.getOutTradeNo();
        String transactionId = payRecord.getAgtOrdNum();
        String outTradeNo = payRecord.getOutTradeNo();
        BigDecimal amount = payRecord.getPayAmount();
        log.info("开始发起退款，payRecordId:{}，outTradeNo:{}，orderId:{}，payModel:{}，payType:{}", payRecord.getId(), outTradeNo, payRecord.getOrderId(), payRecord.getPayModel(), payRecord.getPayType());
        if (amount.compareTo(BigDecimal.ZERO) <= 0) {
            String orderId = payRecord.getOrderId();
            log.info("零元订单退款，先执行本地取消与退款记录落库，payRecordId:{}，outTradeNo:{}，orderId:{}", payRecord.getId(), outTradeNo, orderId);
            cancelOrder(orderId, false);
            updateStateToCancel(id);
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
            log.info("零元退款记录已创建，payRecordId:{}，refundRecordId:{}，outTradeNo:{}，refundTradeNo:{}", payRecord.getId(), refundRecord.getId(), outTradeNo, wxRefundNo);
            if (PayTypeEnum.REG.getValue().equals(payRecord.getPayType())) {
                log.info("零元挂号退款准备同步HIS，payRecordId:{}，refundRecordId:{}，outTradeNo:{}", payRecord.getId(), refundRecord.getId(), outTradeNo);
                this.hisSyncService.cancelRegisterSyncHis(refundRecord.getId());
                return null;
            }
            return null;
        }
        Assert.isTrue(refundAmt.compareTo(BigDecimal.ZERO) > 0, "金额为0，无法进行退款");
        Assert.isTrue(refundAmt.compareTo(amount) <= 0, "退款金额大于支付金额，无法进行退款");
        String orderId2 = payRecord.getOrderId();
        if (PayTypeEnum.REG.getValue().equals(payRecord.getPayType())) {
            cancelOrder(orderId2, false);
        }
        try {
            Integer userId = payRecord.getUserId();
            User user = this.userMapper.selectById(userId);
            new HashMap();
            log.info("退款渠道选择完成，payRecordId:{}，outTradeNo:{}，orderId:{}，payModel:{}，refundTradeNo:{}", payRecord.getId(), outTradeNo, orderId2, payRecord.getPayModel(), wxRefundNo);
            if (payRecord.getPayModel().equals(PayModelEnum.WXPAY.getValue())) {
                refundResult = wxRefund(id, transactionId, outTradeNo, wxRefundNo, refundAmt, user, amount);
            } else if (payRecord.getPayModel().equals(PayModelEnum.ALIPAY.getValue())) {
                refundResult = aliPayRefund(transactionId, outTradeNo, wxRefundNo, refundAmt);
            } else {
                throw ServiceException.newInstance("不支持改类型记录退款", null);
            }
            String resultCode = refundResult.get("resultCode");
            if (!refundResult.isEmpty() && "SUCCESS".equals(resultCode)) {
                RefundRecord refundRecord2 = new RefundRecord();
                refundRecord2.setPayRecordId(payRecord.getId());
                refundRecord2.setOutTradeNo(outTradeNo);
                refundRecord2.setRefundTradeNo(wxRefundNo);
                refundRecord2.setRefundAmount(refundAmt);
                refundRecord2.setRefundFee(BigDecimal.ZERO);
                refundRecord2.setRefundStatus(0);
                refundRecord2.setRefundTime(new Date());
                refundRecord2.setSyncStatus(SyncStatusEnum.INIT.getValue());
                refundRecord2.setCreateBy("system");
                refundRecord2.setCreateTime(new Date());
                this.refundRecordMapper.insert(refundRecord2);
                log.info("退款记录创建成功，payRecordId:{}，refundRecordId:{}，outTradeNo:{}，refundTradeNo:{}，resultCode:{}", payRecord.getId(), refundRecord2.getId(), outTradeNo, wxRefundNo, resultCode);
                if (PayTypeEnum.REG.getValue().equals(payRecord.getPayType())) {
                    this.hisSyncService.cancelRegisterSyncHis(refundRecord2.getId());
                }
                return refundResult.get("refundId");
            }
            String errCodeDes = "未知错误";
            if (!refundResult.isEmpty()) {
                errCodeDes = String.format("%s-%s", refundResult.get("errCodeDes"), refundResult.get("errCode"));
            }
            log.error("发起退款失败，payRecordId:{}，outTradeNo:{}，orderId:{}，refundTradeNo:{}，resultCode:{}，errCode:{}，errCodeDes:{}", payRecord.getId(), outTradeNo, orderId2, wxRefundNo, resultCode, refundResult.get("errCode"), refundResult.get("errCodeDes"));
            throw ServiceException.newInstance("发起退款失败，" + errCodeDes, null);
        } catch (Exception e) {
            log.error("发起退款异常，payRecordId:{}，outTradeNo:{}，orderId:{}，refundTradeNo:{}", payRecord.getId(), outTradeNo, orderId2, wxRefundNo, e);
            throw ServiceException.newInstance("发起退款失败", e);
        }
    }

    private Map<String, String> wxRefund(Integer id, String transactionId, String outTradeNo, String refundNo, BigDecimal amount, User user, BigDecimal totalAmount) throws WxPayException {
        WxPayRefundRequest request = new WxPayRefundRequest();
        if (StringUtils.isNotBlank(transactionId)) {
            request.setTransactionId(transactionId);
        } else {
            request.setOutTradeNo(outTradeNo);
        }
        request.setOutRefundNo(refundNo);
        int fee = amount.multiply(BigDecimal.valueOf(100L)).intValue();
        int totalFee = totalAmount.multiply(BigDecimal.valueOf(100L)).intValue();
        request.setTotalFee(Integer.valueOf(totalFee));
        request.setRefundFee(Integer.valueOf(fee));
        String notifyUrl = String.format("%s/api/pay_record/refund_wx_callback/%s", this.wepayCallbackDomain, id);
        request.setNotifyUrl(notifyUrl);
        log.info("开始微信退款请求，payRecordId:{}，outTradeNo:{}，outRefundNo:{}", id, outTradeNo, refundNo);
        WxPayRefundResult refundResponse = null;
        if (user.getSource().intValue() == 2) {
            request.setOpUserId(this.mpPayService.getConfig().getMchId());
            refundResponse = this.mpPayService.refund(request);
        } else if (user.getSource().intValue() == 1) {
            request.setOpUserId(this.wxPayService.getConfig().getMchId());
            refundResponse = this.wxPayService.refund(request);
        }
        Map<String, String> resultMap = new HashMap<>();
        if (refundResponse != null) {
            resultMap.put("resultCode", refundResponse.getResultCode());
            if (Objects.nonNull(refundResponse) && "SUCCESS".equals(refundResponse.getResultCode())) {
                resultMap.put("errCode", refundResponse.getErrCode());
                resultMap.put("errCodeDes", refundResponse.getErrCodeDes());
                log.info("微信退款请求成功，payRecordId:{}，outTradeNo:{}，outRefundNo:{}，resultCode:{}", id, outTradeNo, refundNo, refundResponse.getResultCode());
            } else {
                resultMap.put("refundId", refundResponse.getRefundId());
                log.warn("微信退款请求返回非成功结果，payRecordId:{}，outTradeNo:{}，outRefundNo:{}，resultCode:{}，errCode:{}，errCodeDes:{}", id, outTradeNo, refundNo, refundResponse.getResultCode(), refundResponse.getErrCode(), refundResponse.getErrCodeDes());
            }
        } else {
            log.error("微信退款请求返回空结果，payRecordId:{}，outTradeNo:{}，outRefundNo:{}", id, outTradeNo, refundNo);
        }
        return resultMap;
    }

    private Map<String, String> aliPayRefund(String transactionId, String outTradeNo, String refundNo, BigDecimal amount) {
        log.info("开始支付宝退款请求，outTradeNo:{}，outRefundNo:{}", outTradeNo, refundNo);
        RefundDTO refundDTO = new RefundDTO();
        refundDTO.setTradeNo(transactionId);
        refundDTO.setRefundAmount(amount.setScale(2, RoundingMode.HALF_UP).toString());
        refundDTO.setOutTradeNo(outTradeNo);
        refundDTO.setRefundOutTradeNo(refundNo);
        String outRequestNo = IdUtil.fastSimpleUUID();
        refundDTO.setOutRequestNo(outRequestNo);
        AlipayTradeRefundResponse response = this.alipayCommerceMedicalService.refundApply(refundDTO);
        Map<String, String> resultMap = new HashMap<>();
        if (response == null) {
            resultMap.put("resultCode", "FAIL");
            log.error("支付宝退款请求返回空结果，outTradeNo:{}，outRefundNo:{}", outTradeNo, refundNo);
            return resultMap;
        }
        resultMap.put("resultCode", "SUCCESS");
        resultMap.put("refundId", response.getOutTradeNo());
        log.info("支付宝退款请求成功，outTradeNo:{}，outRefundNo:{}，resultCode:SUCCESS", outTradeNo, refundNo);
        return resultMap;
    }

    @Transactional
    public int autoCloseTimeoutPay() {
        return this.baseMapper.closeTimeoutPayRecord();
    }

    public PayRecord saveZeroRegisterPayRecord(RegisterRecord registerRecord, Integer payModel) {
        PayRecord t = new PayRecord();
        t.setUserId(registerRecord.getUserId());
        t.setPatientId(registerRecord.getPatientId());
        t.setOrderId(registerRecord.getOrderId());
        t.setPayType(PayTypeEnum.REG.getValue());
        t.setPayModel(payModel);
        t.setPayTime(new Date());
        t.setPayState(PayStatusEnum.SUCCESS.getValue());
        t.setOutTradeNo(registerRecord.getOutTradeNo());
        t.setPayTitle(registerRecord.getPatientName() + "挂号费");
        t.setPayAmount(BigDecimal.ZERO);
        t.setPayState(PayStatusEnum.SUCCESS.getValue());
        t.setSyncStatus(SyncStatusEnum.INIT.getValue());
        t.setCreateBy(registerRecord.getCreateBy());
        t.setCreateTime(new Date());
        this.baseMapper.insert(t);
        return t;
    }

    @Transactional
    public void refundWxCallback(HttpServletRequest request, Integer payRecordId) {
        Assert.isTrue(IntHelper.nonNull(payRecordId), "支付记录ID参数不能为空");
        PayRecord payRecord = this.baseMapper.selectById(payRecordId);
        Assert.notNull(payRecord, "支付记录信息未找到");
        if (PayStatusEnum.REFUND.getValue().equals(payRecord.getPayState())) {
            log.warn("微信退款回调跳过，支付记录已是退款状态，payRecordId:{}", payRecordId);
            return;
        }
        RefundRecord refundRecord = this.refundRecordMapper.selectByPayId(payRecord.getId());
        Assert.notNull(refundRecord, "退款记录信息未找到");
        try {
            // 微信退款回调同样读取原始 XML，只提取退款状态和完成时间。
            log.info("开始处理微信退款回调，payRecordId:{}，refundRecordId:{}", payRecordId, refundRecord.getId());
            String xmlResult = IOUtils.toString(request.getInputStream(), request.getCharacterEncoding());
            if (StringUtils.isBlank(xmlResult)) {
                throw ServiceException.newInstance("xml内容为null", null);
            }
            WxPayRefundNotifyResult wxPayRefundNotifyResult = this.wxPayService.parseRefundNotifyResult(xmlResult);
            if (Objects.isNull(wxPayRefundNotifyResult)) {
                throw ServiceException.newInstance("解析内容为null", null);
            }
            String returnCode = wxPayRefundNotifyResult.getReturnCode();
            if (!"SUCCESS".equals(returnCode)) {
                throw ServiceException.newInstance("returnCode FAIL", null);
            }
            WxPayRefundNotifyResult.ReqInfo reqInfo = wxPayRefundNotifyResult.getReqInfo();
            if (Objects.isNull(reqInfo)) {
                throw ServiceException.newInstance("reqInfo is null", null);
            }
            String refundStatus = reqInfo.getRefundStatus();
            String successTime = reqInfo.getSuccessTime();
            log.info("微信退款回调解析完成，payRecordId:{}，refundRecordId:{}，refundStatus:{}", payRecordId, refundRecord.getId(), refundStatus);
            if ("SUCCESS".equals(refundStatus)) {
                Date time = DateUtil.parse(successTime, "yyyy-MM-dd HH:mm:ss");
                this.baseMapper.updatePayStateToRefund(payRecordId, refundRecord.getRefundAmount());
                this.refundRecordMapper.updateRefundStatusToSuccess(refundRecord.getId(), time);
                this.messageService.refundPayMsg(refundRecord);
                log.info("微信退款回调处理成功，payRecordId:{}，refundRecordId:{}", payRecordId, refundRecord.getId());
            } else {
                this.refundRecordMapper.updateRefundStatusToFailure(refundRecord.getId());
                log.warn("微信退款回调状态失败，payRecordId:{}，refundRecordId:{}，refundStatus:{}", payRecordId, refundRecord.getId(), refundStatus);
            }
        } catch (ServiceException e) {
            throw e;
        } catch (Exception e2) {
            log.error("微信退款回调处理异常，payRecordId:{}，refundRecordId:{}", payRecordId, refundRecord.getId(), e2);
            throw ServiceException.newInstance("出现未知异常：" + e2.getMessage(), e2);
        }
    }

    public PayRecord selectByOutTradeNo(String outTradeNo) {
        return this.baseMapper.selectByOutTradeNo(outTradeNo);
    }

    public PayRecord selectByOrderIdAndPayMode(String orderId, Integer payMode) {
        return this.baseMapper.selectByOrderIdAndPayMode(orderId, payMode);
    }

    public PayRecord selectByOrderId(String orderId) {
        return this.baseMapper.selectByOrderId(orderId);
    }

    public PayRecordServiceVO.CreateWithAlipayRes createWithAlipay(String openId, Integer userId, Integer patientId, String orderId, String title, BigDecimal amount, Integer payType, String payOrdId, String authId, Integer payModel, Integer serviceTypeTargetId, String outTradeNo) {
        PayRecord pay = new PayRecord();
        pay.setUserId(userId);
        pay.setPatientId(patientId);
        pay.setOrderId(orderId);
        pay.setOutTradeNo(outTradeNo);
        pay.setPayTitle(title);
        pay.setPayAmount(amount);
        pay.setPayTime(new Date());
        pay.setPayState(0);
        pay.setPayType(payType);
        pay.setPayModel(payModel);
        pay.setAgtOrdNum("");
        pay.setSyncStatus(1);
        pay.setCreateBy("");
        pay.setCreateTime(new Date());
        pay.setUpdateBy("");
        pay.setUpdateTime(new Date());
        this.baseMapper.insert(pay);
        Map<String, Object> attachMap = new HashMap<>();
        attachMap.put("payRecordId", pay.getId());
        attachMap.put("serviceTypeTargetId", serviceTypeTargetId);
        AlipayCommerceMedicalRecord medicalRecord = this.alipayCommerceMedicalRecordService.getLastRecordByUserId(userId);
        if (medicalRecord == null) {
            throw ServiceException.newInstance("获取支付宝授权记录失败！", null);
        }
        PayDTO payDTO = PayDTO.builder().buyerId(openId).payOrdId(payOrdId).isInsurancePay(Boolean.valueOf(payModel.intValue() == 3)).outTradeNo(outTradeNo).medicalRecord(medicalRecord).totalAmount(amount.setScale(2, RoundingMode.HALF_UP).toString()).subject(title).body(attachMap).build();
        TradePayDTO response = this.alipayCommerceMedicalService.tradeAppPay(payDTO);
        PayRecordServiceVO.CreateWithAlipayRes res = new PayRecordServiceVO.CreateWithAlipayRes();
        if (payModel.intValue() == 3) {
            String orderStr = response.getBody();
            res.setOrderStr(orderStr);
            res.setTradeNo(response.getTradeNo());
        } else {
            String tradeNo = response.getTradeNo();
            pay.setAgtOrdNum(tradeNo);
            this.baseMapper.updateAgtOrdNum(pay.getId(), tradeNo);
            res.setTradeNo(tradeNo);
        }
        res.setPay(pay);
        return res;
    }

    @Transactional
    public PayRecordServiceVO.CreateWithAlipayRes reWithAlipay(Integer registerRecordId, String openId, String clientIp, Boolean isInsurancePay) {
        RegisterRecord registerRecord = this.registerRecordMapper.selectById(registerRecordId);
        String orderId = registerRecord.getOrderId();
        PayRecord payRecord = this.baseMapper.selectByOrderId(orderId);
        Assert.notNull(payRecord, "支付信息未找到");
        BigDecimal amount = payRecord.getPayAmount();
        String title = payRecord.getPayTitle();
        String aliOrderNo = UUID.randomUUID().toString().replaceAll("-", "");
        this.baseMapper.updateOutTradeNo(payRecord.getId(), aliOrderNo);
        payRecord.setOutTradeNo(aliOrderNo);
        Map<String, Object> attachMap = new HashMap<>();
        attachMap.put("payRecordId", payRecord.getId());
        attachMap.put("serviceTypeTargetId", registerRecord.getId());
        PayDTO payDTO = PayDTO.builder().buyerId(openId).payOrdId(orderId).isInsurancePay(isInsurancePay).outTradeNo(aliOrderNo).insurancePayScene("").totalAmount(amount.setScale(2, RoundingMode.HALF_UP).toString()).subject(title).body(attachMap).build();
        TradePayDTO response = this.alipayCommerceMedicalService.tradeAppPay(payDTO);
        PayRecordServiceVO.CreateWithAlipayRes res = new PayRecordServiceVO.CreateWithAlipayRes();
        if (isInsurancePay.booleanValue()) {
            String orderStr = response.getBody();
            res.setOrderStr(orderStr);
        } else {
            String tradeNo = response.getTradeNo();
            payRecord.setAgtOrdNum(tradeNo);
            this.baseMapper.updateAgtOrdNum(payRecord.getId(), tradeNo);
            res.setTradeNo(tradeNo);
        }
        res.setPay(payRecord);
        return res;
    }

    @Transactional
    public Boolean paymentAliCheck(Integer payRecordId) {
        PayRecord payRecord = this.baseMapper.selectById(payRecordId);
        if (Objects.isNull(payRecord)) {
            log.warn("支付宝订单查询跳过，支付记录不存在，payRecordId:{}", payRecordId);
            return true;
        }
        return paymentAliCheck(payRecord);
    }

    public PayStatusEnum checkAliPayResult(String aliTradeNode) {
        AlipayTradeQueryResponse response = this.alipayCommerceMedicalService.tradeQuery(aliTradeNode);
        try {
            if (response != null) {
                if (!response.isSuccess()) {
                    log.info("response success fail!code:{}", response.getCode());
                    return PayStatusEnum.FAIL;
                }
                String tradeState = response.getTradeStatus();
                switch (tradeState) {
                    case "TRADE_SUCCESS":
                        return PayStatusEnum.SUCCESS;
                    case "WAIT_BUYER_PAY":
                        return PayStatusEnum.INIT;
                    case "TRADE_CLOSED":
                        return PayStatusEnum.FAIL;
                    case "TRADE_FINISHED":
                        return PayStatusEnum.SUCCESS;
                    default:
                        return PayStatusEnum.FAIL;
                }
            }
            throw ServiceException.newInstance("检查订单状态出现异常[调用支付宝服务失败]", null);
        } catch (Exception e) {
            log.error("调用支付宝查询订单出现异常", e);
            throw ServiceException.newInstance("调用支付宝查询订单出现异常", e);
        }
    }

    @Transactional
    public Boolean paymentAliCheck(PayRecord payRecord) {
        if (payRecord.getPayState().intValue() != 0) {
            log.info("支付宝订单查询跳过，支付状态无需处理，payRecordId:{}，outTradeNo:{}，payState:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getPayState());
            return true;
        }
        if (payRecord.getPayModel().intValue() != 1 && payRecord.getPayModel().intValue() != 3) {
            log.info("支付宝订单查询跳过，支付方式不是支付宝，payRecordId:{}，outTradeNo:{}，payModel:{}", payRecord.getId(), payRecord.getOutTradeNo(), payRecord.getPayModel());
            return true;
        }
        String aliTradeNode = payRecord.getAgtOrdNum();
        log.info("开始查询支付宝订单状态，payRecordId:{}，outTradeNo:{}，agtOrdNum:{}", payRecord.getId(), payRecord.getOutTradeNo(), aliTradeNode);
        AlipayTradeQueryResponse response = this.alipayCommerceMedicalService.tradeQuery(aliTradeNode);
        try {
            if (response != null) {
                String tradeState = response.getTradeStatus();
                log.info("支付宝订单状态查询完成，payRecordId:{}，outTradeNo:{}，tradeState:{}", payRecord.getId(), payRecord.getOutTradeNo(), tradeState);
                if ("TRADE_SUCCESS".equals(tradeState)) {
                    return true;
                }
                if ("TRADE_CLOSED".equals(tradeState)) {
                    log.warn("支付宝订单已关闭，准备取消本地订单，payRecordId:{}，outTradeNo:{}", payRecord.getId(), payRecord.getOutTradeNo());
                    paymentCancel(payRecord.getId(), true);
                    return true;
                }
                if ("WAIT_BUYER_PAY".equals(tradeState) || "TRADE_FINISHED".equals(tradeState)) {
                    return false;
                }
                throw ServiceException.newInstance("检查订单状态出现异常[未知的状态码（tradeState）]", null);
            }
            throw ServiceException.newInstance("检查订单状态出现异常[调用微信服务失败]", null);
        } catch (Exception e) {
            log.error("调用支付宝查询订单出现异常，payRecordId:{}，outTradeNo:{}", payRecord.getId(), payRecord.getOutTradeNo(), e);
            throw ServiceException.newInstance("调用支付宝查询订单出现异常", e);
        }
    }

    @Transactional(rollbackFor = Exception.class)
    public void paymentAlipayCallback(HttpServletRequest request) throws Exception {
        Map<String, String> params = new HashMap<>();
        Map<String, String[]> requestParams = request.getParameterMap();
        for (String name : requestParams.keySet()) {
            String[] values = requestParams.get(name);
            String valueStr = "";
            int i = 0;
            while (i < values.length) {
                valueStr = i == values.length - 1 ? valueStr + values[i] : valueStr + values[i] + ",";
                i++;
            }
            params.put(name, valueStr);
        }
        String trade_status = new String(request.getParameter("trade_status").getBytes(StandardCharsets.ISO_8859_1), StandardCharsets.UTF_8);
        if (!"TRADE_FINISHED".equals(trade_status) && !"TRADE_SUCCESS".equals(trade_status)) {
            throw ServiceException.newInstance("支付宝返回的交易状态不正确（trade_status=" + trade_status + "）", null);
        }
        String bodyStr = params.get("body");
        JSONObject body = JSONUtil.parseObj(bodyStr);
        Integer payRecordId = body.getInt("payRecordId");
        Integer serviceTypeTargetId = body.getInt("serviceTypeTargetId");
        String tradeNo = params.get("trade_no");
        String gmtPayment = params.get("gmt_payment");
        log.info("收到支付宝支付成功回调，payRecordId:{}，serviceTypeTargetId:{}，tradeNo:{}，tradeStatus:{}", payRecordId, serviceTypeTargetId, tradeNo, trade_status);
        String fundBillListStr = params.get("fund_bill_list");
        saveCommAmt(payRecordId, fundBillListStr);
        paymentCallbackHandle("ALIPAY", payRecordId, tradeNo, DateUtil.parse(gmtPayment, "yyyy-MM-dd HH:mm:ss"), serviceTypeTargetId, tradeNo);
    }

    @Transactional(rollbackFor = Exception.class)
    public void saveCommAmt(Integer payRecordId, String fundBillListStr) {
        if (StrUtil.isEmpty(fundBillListStr)) {
            return;
        }
        String amount = "";
        List<FundBillItem> list = JSONUtil.toList(fundBillListStr, FundBillItem.class);
        Iterator<FundBillItem> it = list.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            FundBillItem item = it.next();
            if (item.getFundChannel().equals("OUTSIDECARD")) {
                amount = item.getAmount();
                break;
            }
        }
        PayRecord payRecord = new PayRecord();
        payRecord.setId(payRecordId);
        payRecord.setCommMedicalAmt(amount);
        saveOrUpdate(payRecord);
    }

    public RespHisMIPreSettlementVo handleMedicalInsurance(String cardNo, String outTradeNo, String hisRegisterId, String feeBillId, String medialAuthId, String uldLatlnt, Integer userId) {
        AlipayCommerceMedicalRecord record = this.alipayCommerceMedicalRecordService.getLastRecordByUserId(userId);
        if (record == null) {
            throw ServiceException.newInstance("获取医保授权记录失败！", null);
        }
        ReqHisMIPreSettlementVo reqVo = new ReqHisMIPreSettlementVo();
        reqVo.setCardNo(cardNo);
        reqVo.setOrderId(outTradeNo);
        reqVo.setPayModel("1");
        reqVo.setRegisterId(hisRegisterId);
        reqVo.setFeeBillId(feeBillId);
        reqVo.setCreateUserID(this.hisConfig.getCreateUserID());
        reqVo.setPayAuthNo(record.getPayAuthNo());
        reqVo.setUldLatlnt(uldLatlnt);
        RespHisMIPreSettlementVo respVo = this.wrapperHisRemoteService.checkMIPreSettlement(reqVo);
        return respVo;
    }

    @Transactional(rollbackFor = Exception.class)
    public PayRecord saveAliCommerceMedicalInfo(Integer parRecordId, RespHisMIPreSettlementVo vo) {
        PayRecord payRecord = getById(parRecordId);
        payRecord.setPayAmount(vo.getOwnPayAmt());
        payRecord.setFeeSumamt(vo.getFeeSumamt());
        payRecord.setFundPay(vo.getFundPay());
        payRecord.setPsnAcctPay(vo.getPsnAcctPay());
        payRecord.setDeposit(vo.getDeposit());
        saveOrUpdate(payRecord);
        return payRecord;
    }

    @Transactional(rollbackFor = Exception.class)
    public void updateStateToCancel(Integer id) {
        PayRecord payRecord = getById(id);
        payRecord.setPayState(4);
        saveOrUpdate(payRecord);
    }
}
