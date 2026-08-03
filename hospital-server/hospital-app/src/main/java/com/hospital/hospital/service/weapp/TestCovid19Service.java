package com.hospital.server.service.weapp;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.DesensitizedUtil;
import cn.hutool.core.util.IdUtil;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.github.binarywang.wxpay.bean.order.WxPayMpOrderResult;
import com.hospital.server.core.Assert;
import com.hospital.server.core.IntHelper;
import com.hospital.server.core.ServiceException;
import com.hospital.server.enums.WXAPPType;
import com.hospital.server.exception.HisRemoteException;
import com.hospital.server.feign.WrapperHisRemoteService;
import com.hospital.server.mapper.CovidTestRecordMapper;
import com.hospital.server.mapper.PatientMapper;
import com.hospital.server.model.CovidTestRecord;
import com.hospital.server.model.Patient;
import com.hospital.server.model.PayRecord;
import com.hospital.server.vo.*;
import com.hospital.server.vo.app.PayRecordServiceVO;
import com.hospital.server.vo.app.TestCovid19ControllerVO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.*;

@Service
public class TestCovid19Service extends ServiceImpl<CovidTestRecordMapper, CovidTestRecord> {
    private static final Logger log = LoggerFactory.getLogger(TestCovid19Service.class);
    private static final String hospitalName = "汝州市中医院";
    private static final String ONE_TEST_ITEM_NAME = "新型冠状病毒核酸检测（标本单采）";
    private static final String MATERIAL_ITEM_NAME = "新型冠状病毒2019-ncov核酸检测试剂盒";
    private static final String KangYuanBox = "新型冠状病毒（2019-nCov）抗原检测试剂盒";
    private static final String KangYuanTest = "新型冠状病毒抗原检测";
    @Resource
    private WrapperHisRemoteService wrapperHisRemoteService;
    @Resource
    private PatientMapper patientMapper;
    @Resource
    private PayRecordService payRecordService;
    @Resource
    private CovidTestRecordMapper covidTestRecordMapper;

    public Map<String, Object> getCovid19TestType(Integer userId, Integer patientId) {
        Patient patient;
        if (IntHelper.nonNull(patientId)) {
            patient = this.patientMapper.selectById(patientId);
            Assert.notNull(patient, "就诊人信息未找到");
        } else {
            patient = this.patientMapper.selectDefault(userId);
        }
        List<RespHisTestTypeVo> respHisTestTypeVo = this.wrapperHisRemoteService.getHSTestType();
        ArrayList arrayList = new ArrayList();
        RespHisTestTypeVo materialTestType = null;
        RespHisTestTypeVo kangYuanBox = null;
        for (RespHisTestTypeVo vo : respHisTestTypeVo) {
            if (!vo.getFName().equals(ONE_TEST_ITEM_NAME) && !vo.getFName().equals(MATERIAL_ITEM_NAME) && !vo.getFName().equals(KangYuanBox) && !vo.getFName().equals(KangYuanTest)) {
                TestCovid19ControllerVO.CovidTestTypeRes tmp = new TestCovid19ControllerVO.CovidTestTypeRes();
                BeanUtil.copyProperties(vo, tmp);
                arrayList.add(tmp);
            } else if (vo.getFName().equals(MATERIAL_ITEM_NAME)) {
                materialTestType = vo;
            } else if (vo.getFName().equals(KangYuanBox)) {
                kangYuanBox = vo;
            }
        }
        for (RespHisTestTypeVo vo2 : respHisTestTypeVo) {
            if (vo2.getFName().equals(ONE_TEST_ITEM_NAME)) {
                TestCovid19ControllerVO.CovidTestTypeRes tmp2 = new TestCovid19ControllerVO.CovidTestTypeRes();
                BeanUtil.copyProperties(vo2, tmp2);
                if (materialTestType != null) {
                    Float materialPrice = materialTestType.getFPrice();
                    Float oneTestPrice = vo2.getFPrice();
                    BigDecimal bigMaterialPrice = new BigDecimal(materialPrice.floatValue());
                    BigDecimal bigOneTestPrice = new BigDecimal(oneTestPrice.floatValue());
                    tmp2.setFPrice(bigOneTestPrice.add(bigMaterialPrice));
                }
                arrayList.add(tmp2);
            } else if (vo2.getFName().equals(KangYuanTest)) {
                TestCovid19ControllerVO.CovidTestTypeRes kangYuanTest = new TestCovid19ControllerVO.CovidTestTypeRes();
                BeanUtil.copyProperties(vo2, kangYuanTest);
                if (kangYuanBox != null) {
                    Float kangYuanBoxPrice = kangYuanBox.getFPrice();
                    Float kangYuanPrice = vo2.getFPrice();
                    BigDecimal boxPrice = new BigDecimal(kangYuanBoxPrice.floatValue());
                    BigDecimal price = new BigDecimal(kangYuanPrice.floatValue());
                    kangYuanTest.setFPrice(price.add(boxPrice));
                }
                arrayList.add(kangYuanTest);
            }
        }
        Map<String, Object> rt = new HashMap<>();
        rt.put("list", arrayList);
        rt.put("patient", patient);
        return rt;
    }

    /**
     * 创建核酸检测缴费记录并发起微信支付。
     */
    @Transactional
    public TestCovid19ControllerVO.PaymentRes create(Integer userId, String openid, String typeId, TestCovid19ControllerVO.CreateReq dto, String clientIp) {
        log.info("开始创建核酸检测缴费记录，userId:{}，patientId:{}，typeId:{}", userId, dto == null ? null : dto.getPatientId(), typeId);
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.hasLength(openid, "用户openId参数不能为空");
        Assert.hasLength(typeId, "类型参数不能为空");
        Assert.notNull(dto, "参数不能为空");
        Integer patientId = dto.getPatientId();
        Assert.isTrue(IntHelper.nonNull(patientId), "就诊人ID参数不能为空");
        Patient patient = this.patientMapper.selectById(patientId);
        Assert.notNull(patient, "就诊人信息未找到");
        Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到[2]");
        Assert.isTrue(patient.getIsDelete().intValue() == 0, "就诊人信息已删除");
        String orderId = IdUtil.fastSimpleUUID();
        String outTradeNo = UUID.randomUUID().toString().replaceAll("-", "");
        CovidTestRecord record = new CovidTestRecord();
        record.setUserId(userId);
        record.setPatientId(patientId);
        record.setPatientName(patient.getName());
        record.setCalcFlag(dto.getFCalcFlag());
        record.setFeeItemId(dto.getFFeeItemID());
        record.setItemCheckTypeId(dto.getFItemCheckTypeId());
        record.setItemClassTypeId(dto.getFItemClassTypeId());
        record.setItemId(dto.getFItemId());
        record.setItemSampleTubeType(dto.getFItemSampleTubeType());
        record.setItemTypeID(dto.getFItemTypeID());
        record.setFName(dto.getFName());
        record.setFNumber(dto.getFNumber());
        record.setPrice(dto.getfPrice());
        record.setFUnit(dto.getFUnit());
        record.setOrderId(orderId);
        record.setOutTradeNo(outTradeNo);
        record.setSource(2);
        record.setSyncStatus(1);
        record.setCreateBy("");
        record.setCreateTime(new Date());
        record.setUpdateBy("");
        record.setUpdateTime(new Date());
        record.setStatus(0);
        this.baseMapper.insert(record);
        log.info("核酸检测缴费记录已创建，covidTestRecordId:{}，userId:{}，patientId:{}", record.getId(), userId, patientId);
        BigDecimal payAmount = dto.getfPrice();
        if ("weapp".equals(typeId) || "h5app".equals(typeId)) {
            WXAPPType wxappType = "weapp".equals(typeId) ? WXAPPType.WEAPP : WXAPPType.MP;
            PayRecordServiceVO.CreateWithWepayRes wepayRes = this.payRecordService.createWithWepay(openid, userId, patientId, record.getOrderId(), "门诊缴费", payAmount, 1, clientIp, record.getId(), wxappType, outTradeNo);
            PayRecord pay = wepayRes.getPay();
            log.info("核酸检测微信支付记录已创建，covidTestRecordId:{}，payRecordId:{}，wxappType:{}", record.getId(), pay == null ? null : pay.getId(), wxappType);
            TestCovid19ControllerVO.PaymentRes res = new TestCovid19ControllerVO.PaymentRes();
            if (payAmount.equals(new BigDecimal(0).setScale(2, RoundingMode.HALF_UP))) {
                String transactionId = UUID.randomUUID().toString().replaceAll("-", "");
                Date paymentSucceedDate = new Date();
                Integer serviceTypeTargetId = record.getId();
                this.payRecordService.paymentCallbackHandle("WEPAY", pay.getId(), transactionId, paymentSucceedDate, serviceTypeTargetId);
            } else {
                WxPayMpOrderResult order = wepayRes.getOrder();
                res.setWxPayMpOrderResult(order);
            }
            res.setPayRecord(pay);
            res.setAppId(wepayRes.getAppId());
            return res;
        }
        if ("aliapp".equals(typeId)) {
            throw new ServiceException("支付宝支付未实现", null);
        }
        throw new ServiceException("未知登陆类型", null);
    }

    public RespRegistToFeeOutVo registCovid19(Patient patient, BigDecimal regFee, String fItemId, String feeItemId, String orderId) {
        ReqRegistToFeeOutVo reqRegistToFeeOutVo = new ReqRegistToFeeOutVo();
        reqRegistToFeeOutVo.setRegFee(regFee);
        reqRegistToFeeOutVo.setFItemId(fItemId);
        reqRegistToFeeOutVo.setFFeeItemId(feeItemId);
        reqRegistToFeeOutVo.setName(patient.getName());
        reqRegistToFeeOutVo.setSex(String.valueOf(patient.getSex()));
        reqRegistToFeeOutVo.setMobile(patient.getMobile());
        reqRegistToFeeOutVo.setAddress(patient.getAddress());
        reqRegistToFeeOutVo.setFICNo(patient.getCardNo());
        reqRegistToFeeOutVo.setPayModel("20");
        reqRegistToFeeOutVo.setOrderId(orderId);
        RespRegistToFeeOutVo respRegistToFeeOutVo = null;
        try {
            respRegistToFeeOutVo = this.wrapperHisRemoteService.registToFeeOut(reqRegistToFeeOutVo);
        } catch (HisRemoteException e) {
            log.warn("核酸检查挂号失败", e);
        }
        return respRegistToFeeOutVo;
    }

    public Map<String, Object> getCovid19ResultsInfos(Integer userId, Integer patientId, Date beginDate, Date endDate) {
        Patient patient;
        if (IntHelper.nonNull(patientId)) {
            patient = this.patientMapper.selectById(patientId);
            Assert.notNull(patient, "就诊人信息未找到");
        } else {
            patient = this.patientMapper.selectDefault(userId);
        }
        ReqGetLisResultsInfosVo vo = new ReqGetLisResultsInfosVo();
        vo.setCardNo(patient.getCardNo());
        vo.setBeginDate(DateUtil.format(beginDate, DatePattern.PURE_DATE_PATTERN));
        vo.setEndDate(DateUtil.format(endDate, DatePattern.PURE_DATE_PATTERN));
        vo.setPatientFrom(0);
        List<RespGetLisResultsInfosVo> list = this.wrapperHisRemoteService.getTestLisResultsInfos(vo);
        ArrayList arrayList = new ArrayList();
        if (list != null && list.size() > 0) {
            for (RespGetLisResultsInfosVo infosVo : list) {
                TestCovid19ControllerVO.CovidTestResultItem testResultItem = new TestCovid19ControllerVO.CovidTestResultItem();
                testResultItem.setInspectId(Integer.valueOf(infosVo.getInspectId()));
                testResultItem.setName(patient.getName());
                testResultItem.setCardNo(DesensitizedUtil.idCardNum(patient.getCardNo(), 2, 2));
                testResultItem.setInspectTime(infosVo.getInspectTime());
                testResultItem.setExamTime(infosVo.getExamTime());
                testResultItem.setOrgName(hospitalName);
                ReqHisSurveyDetailVo reqHisSurveyDetailVo = new ReqHisSurveyDetailVo();
                reqHisSurveyDetailVo.setInspectId(Integer.toString(infosVo.getInspectId()));
                List<RespHisSurveyDetailVo> testResultList = this.wrapperHisRemoteService.getLisInfos(reqHisSurveyDetailVo);
                List<TestCovid19ControllerVO.CovidTestResultDetail> resultDetailList = new ArrayList<>();
                if (testResultList != null && testResultList.size() > 0) {
                    for (RespHisSurveyDetailVo detailVo : testResultList) {
                        TestCovid19ControllerVO.CovidTestResultDetail resultDetail = new TestCovid19ControllerVO.CovidTestResultDetail();
                        resultDetail.setResultId(detailVo.getResultId());
                        resultDetail.setResult(detailVo.getResult());
                        resultDetail.setReportId(detailVo.getReportId());
                        resultDetail.setRefRange(detailVo.getRefRange());
                        resultDetail.setItemName(detailVo.getItemName());
                        resultDetailList.add(resultDetail);
                    }
                }
                testResultItem.setDetailList(resultDetailList);
                arrayList.add(testResultItem);
            }
        }
        Map<String, Object> rt = new HashMap<>();
        rt.put("list", arrayList);
        rt.put("patient", patient);
        return rt;
    }

    public Map<String, Object> getCovidOrderList(Integer userId, Integer patientId) {
        Patient patient;
        Assert.notNull(userId, "用户ID参数不能为空");
        if (patientId == null) {
            patient = this.patientMapper.selectDefault(userId);
        } else {
            patient = this.patientMapper.selectById(patientId);
        }
        Assert.notNull(patient, "就诊人信息未找到");
        Assert.isTrue(patient.getIsDelete().intValue() == 0, "就诊人信息已删除");
        List<CovidTestRecord> records = this.covidTestRecordMapper.selectByPatientIdAndPaySuccess(patient.getId());
        ArrayList arrayList = new ArrayList();
        if (records != null && records.size() > 0) {
            for (CovidTestRecord record : records) {
                TestCovid19ControllerVO.CovidOrderItemRes res = new TestCovid19ControllerVO.CovidOrderItemRes();
                res.setOrderId(record.getOrderId());
                res.setPayTime(DateUtil.format(record.getPayTime(), "yyyy-MM-dd HH:mm:ss"));
                res.setFName(record.getFName());
                arrayList.add(res);
            }
        }
        Map<String, Object> rt = new HashMap<>();
        rt.put("list", arrayList);
        rt.put("patient", patient);
        return rt;
    }

    public TestCovid19ControllerVO.CovidOrderRes getCovidOrderDetail(String orderId) {
        CovidTestRecord covidTestRecord = this.covidTestRecordMapper.selectByOrderId(orderId);
        TestCovid19ControllerVO.CovidOrderRes covidOrderRes = new TestCovid19ControllerVO.CovidOrderRes();
        if (covidTestRecord != null) {
            covidOrderRes.setFName(covidTestRecord.getFName());
            covidOrderRes.setPrice(covidTestRecord.getPrice().intValue());
            covidOrderRes.setRegisterMZNo(covidTestRecord.getRegisterMZNo());
            covidOrderRes.setOrderId(covidTestRecord.getOrderId());
            covidOrderRes.setPayWay("微信支付");
            Integer status = covidTestRecord.getStatus();
            if (status.intValue() == 0) {
                covidOrderRes.setStatus("未支付");
            } else if (status.intValue() == 1) {
                covidOrderRes.setStatus("已支付");
            }
        }
        return covidOrderRes;
    }

    /**
     * 创建免费核酸检测记录，已存在时直接返回现有记录。
     */
    @Transactional
    public CovidTestRecord createForFree(Integer userId, String openid, String typeId, TestCovid19ControllerVO.CreateReq dto, String clientIp) {
        log.info("开始创建免费核酸检测记录，userId:{}，patientId:{}，typeId:{}", userId, dto == null ? null : dto.getPatientId(), typeId);
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.hasLength(openid, "用户openId参数不能为空");
        Assert.hasLength(typeId, "类型参数不能为空");
        Assert.notNull(dto, "参数不能为空");
        Integer patientId = dto.getPatientId();
        Assert.isTrue(IntHelper.nonNull(patientId), "就诊人ID参数不能为空");
        Patient patient = this.patientMapper.selectById(patientId);
        Assert.notNull(patient, "就诊人信息未找到");
        Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到[2]");
        Assert.isTrue(patient.getIsDelete().intValue() == 0, "就诊人信息已删除");
        String orderId = IdUtil.fastSimpleUUID();
        String outTradeNo = UUID.randomUUID().toString().replaceAll("-", "");
        List<CovidTestRecord> covidTestRecord = this.covidTestRecordMapper.selectOneByPatientID(patient.getId());
        if (covidTestRecord != null && covidTestRecord.size() > 0) {
            log.info("免费核酸检测记录已存在，userId:{}，patientId:{}，covidTestRecordId:{}", userId, patient.getId(), covidTestRecord.get(0).getId());
            return covidTestRecord.get(0);
        }
        CovidTestRecord record = new CovidTestRecord();
        record.setUserId(userId);
        record.setPatientId(patientId);
        record.setPatientName(patient.getName());
        record.setCalcFlag(dto.getFCalcFlag());
        record.setFeeItemId(dto.getFFeeItemID());
        record.setItemCheckTypeId(dto.getFItemCheckTypeId());
        record.setItemClassTypeId(dto.getFItemClassTypeId());
        record.setItemId(dto.getFItemId());
        record.setItemSampleTubeType(dto.getFItemSampleTubeType());
        record.setItemTypeID(dto.getFItemTypeID());
        record.setFName(dto.getFName());
        record.setFNumber(dto.getFNumber());
        record.setPrice(dto.getfPrice());
        record.setFUnit(dto.getFUnit());
        record.setOrderId(orderId);
        record.setOutTradeNo(outTradeNo);
        record.setSource(2);
        record.setSyncStatus(1);
        record.setCreateBy("");
        record.setCreateTime(new Date());
        record.setUpdateBy("");
        record.setUpdateTime(new Date());
        record.setStatus(1);
        RespRegistToFeeOutVo respRegistToFeeOutVo = registCovid19(patient, new BigDecimal(0), dto.getFItemId(), dto.getFFeeItemID(), orderId);
        if (respRegistToFeeOutVo != null) {
            record.setRegisterMZNo(respRegistToFeeOutVo.getPatientMZNo());
        }
        this.baseMapper.insert(record);
        log.info("免费核酸检测记录已创建，covidTestRecordId:{}，userId:{}，patientId:{}", record.getId(), userId, patientId);
        return record;
    }
}
