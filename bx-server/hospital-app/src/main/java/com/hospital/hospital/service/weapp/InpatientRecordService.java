package com.hospital.server.service.weapp;

import cn.hutool.core.util.IdUtil;
import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.github.binarywang.wxpay.bean.order.WxPayMpOrderResult;
import com.hospital.server.core.Assert;
import com.hospital.server.core.IntHelper;
import com.hospital.server.core.ServiceException;
import com.hospital.server.enums.PayTypeEnum;
import com.hospital.server.enums.WXAPPType;
import com.hospital.server.feign.WrapperHisRemoteService;
import com.hospital.server.mapper.InpatientInfoMapper;
import com.hospital.server.mapper.InpatientRecordMapper;
import com.hospital.server.mapper.PatientMapper;
import com.hospital.server.model.InpatientRecord;
import com.hospital.server.model.Patient;
import com.hospital.server.model.PayRecord;
import com.hospital.server.utils.DateUtils;
import com.hospital.server.vo.ReqHisZyBillVo;
import com.hospital.server.vo.ReqHisZyPatientVo;
import com.hospital.server.vo.RespHisZyBillVo;
import com.hospital.server.vo.RespHisZyPatientVo;
import com.hospital.server.vo.app.InpatientRecordControllerVO;
import com.hospital.server.vo.app.PayRecordServiceVO;
import io.gitee.chemors.secure.ext.annotations.Desensitization;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.*;

@Service
public class InpatientRecordService extends ServiceImpl<InpatientRecordMapper, InpatientRecord> {
    private static final Logger log = LoggerFactory.getLogger(InpatientRecordService.class);
    private final PatientMapper patientMapper;
    private final WrapperHisRemoteService wrapperHisRemoteService;
    private final PayRecordService payRecordService;
    private final InpatientInfoMapper inpatientInfoMapper;

    public InpatientRecordService(PatientMapper patientMapper, WrapperHisRemoteService wrapperHisRemoteService, PayRecordService payRecordService, InpatientInfoMapper inpatientInfoMapper) {
        this.patientMapper = patientMapper;
        this.wrapperHisRemoteService = wrapperHisRemoteService;
        this.payRecordService = payRecordService;
        this.inpatientInfoMapper = inpatientInfoMapper;
    }

    /**
     * 创建住院缴费订单，按终端类型路由到微信或支付宝支付。
     */
    @Transactional
    public InpatientRecordControllerVO.PaymentRes payment(Integer userId, InpatientRecordControllerVO.PaymentReq dto, String ipAddress, String openid, String typeId) {
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.notNull(dto, "参数内容不能为空");
        BigDecimal amount = dto.getAmount();
        Assert.notNull(amount, "金额参数不能为空");
        Assert.isTrue(amount.compareTo(BigDecimal.ZERO) > 0, "金额参数必须大于零");
        Integer patientId = dto.getPatientId();
        Assert.notNull(patientId, "就诊人ID参数不能为空");
        Patient patient = this.patientMapper.selectById(patientId);
        Assert.notNull(patient, "就诊人信息未找到");
        String zyRegisterId = StringUtils.defaultString(dto.getZyRegisterId());
        String admissionNum = StringUtils.defaultString(dto.getAdmissionNum());
        ReqHisZyPatientVo patientParams = new ReqHisZyPatientVo();
        patientParams.setCardNo(patient.getCardNo());
        int payModel = 0;
        if (typeId.equals("weapp") || typeId.equals("h5app")) {
            payModel = 0;
        } else if (typeId.equals("aliapp")) {
            payModel = 1;
        }
        String orderId = IdUtil.fastSimpleUUID();
        String outTradeNo = IdUtil.fastSimpleUUID();
        InpatientRecord inpatientRecord = new InpatientRecord();
        inpatientRecord.setUserId(userId);
        inpatientRecord.setPatientId(patientId);
        inpatientRecord.setOrderId(orderId);
        inpatientRecord.setZyRegisterId(zyRegisterId);
        inpatientRecord.setAdmissioNum(admissionNum);
        inpatientRecord.setOutTradeNo(outTradeNo);
        inpatientRecord.setPayModel(Integer.valueOf(payModel));
        inpatientRecord.setPayAmount(amount);
        inpatientRecord.setPayTime(null);
        inpatientRecord.setStatus(0);
        inpatientRecord.setSyncStatus(1);
        inpatientRecord.setCreateBy("");
        inpatientRecord.setCreateTime(new Date());
        inpatientRecord.setUpdateBy("");
        inpatientRecord.setUpdateTime(new Date());
        this.baseMapper.insert(inpatientRecord);
        if ("weapp".equals(typeId) || "h5app".equals(typeId)) {
            WXAPPType wxappType = "weapp".equals(typeId) ? WXAPPType.WEAPP : WXAPPType.MP;
            PayRecordServiceVO.CreateWithWepayRes wepayRes = this.payRecordService.createWithWepay(openid, userId, patientId, orderId, "住院缴费", amount, PayTypeEnum.INPATIENT.getValue(), ipAddress, inpatientRecord.getId(), wxappType, outTradeNo);
            PayRecord pay = wepayRes.getPay();
            WxPayMpOrderResult order = wepayRes.getOrder();
            InpatientRecordControllerVO.PaymentRes res = new InpatientRecordControllerVO.PaymentRes();
            res.setPayRecord(pay);
            res.setWxPayMpOrderResult(order);
            res.setInpatientRecord(inpatientRecord);
            res.setAppId(wepayRes.getAppId());
            return res;
        }
        if ("aliapp".equals(typeId)) {
            PayRecordServiceVO.CreateWithAlipayRes alipayRes = this.payRecordService.createWithAlipay(openid, userId, patientId, orderId, "住院缴费", amount, PayTypeEnum.INPATIENT.getValue(), null, null, Integer.valueOf(payModel), inpatientRecord.getId(), outTradeNo);
            InpatientRecordControllerVO.PaymentRes res2 = new InpatientRecordControllerVO.PaymentRes();
            res2.setInpatientRecord(inpatientRecord);
            InpatientRecordControllerVO.AlipayOrderResult alipayOrderResult = new InpatientRecordControllerVO.AlipayOrderResult();
            alipayOrderResult.setTradeNo(alipayRes.getTradeNo());
            res2.setAlipayOrderResult(alipayOrderResult);
            res2.setPayRecord(alipayRes.getPay());
            return res2;
        }
        throw new ServiceException("未知登陆类型", null);
    }

    /**
     * 查询住院患者列表，HIS 异常时保持原有空列表返回行为。
     */
    public Map<String, Object> listData(Integer userId, Integer patientId) {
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
        Map<String, Object> rt = new HashMap<>();
        if (Objects.isNull(patient)) {
            rt.put("list", new ArrayList());
            rt.put("patient", null);
            return rt;
        }
        ReqHisZyPatientVo patientParams = new ReqHisZyPatientVo();
        patientParams.setCardNo(patient.getCardNo());
        List<RespHisZyPatientVo> zyPatientVos = null;
        try {
            zyPatientVos = this.wrapperHisRemoteService.getZYPatientInfo(patientParams);
        } catch (Exception e) {
            log.warn("住院患者列表查询HIS异常，userId:{}，patientId:{}", userId, patientId, e);
        }
        rt.put("list", zyPatientVos);
        rt.put("patient", patient);
        return rt;
    }

    /**
     * 查询当前住院患者详情，HIS 异常时保持空数据返回。
     */
    @Desensitization
    public Map<String, Object> detail(Integer userId, Integer patientId) {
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
        Map<String, Object> rt = new HashMap<>();
        if (Objects.isNull(patient)) {
            rt.put("data", null);
            rt.put("patient", null);
            return rt;
        }
        ReqHisZyPatientVo patientParams = new ReqHisZyPatientVo();
        patientParams.setCardNo(patient.getCardNo());
        try {
            List<RespHisZyPatientVo> zyPatientVos = this.wrapperHisRemoteService.getZYPatientInfo(patientParams);
            RespHisZyPatientVo respHisZyPatientVo = zyPatientVos.stream().filter(i -> {
                return i.getZyState() == 1;
            }).findFirst().orElse(null);
            rt.put("data", respHisZyPatientVo);
            rt.put("patient", patient);
            return rt;
        } catch (Exception e) {
            log.warn("住院患者详情查询HIS异常，userId:{}，patientId:{}", userId, patientId, e);
            rt.put("data", null);
            rt.put("patient", patient);
            return rt;
        }
    }

    @Desensitization
    public Map<String, Object> feeRecord(Integer userId, Integer patientId, String beginDate, String endDate) {
        Map<String, Object> inHospitalInfo = detail(userId, patientId);
        RespHisZyPatientVo vo = (RespHisZyPatientVo) inHospitalInfo.get("data");
        if (vo == null) {
            Map<String, Object> rt = new HashMap<>();
            rt.put("inHospitalInfo", "");
            rt.put("data", new ArrayList());
            rt.put("patient", inHospitalInfo.get("patient"));
            return rt;
        }
        String zyRegisterId = vo.getZyRegisterId();
        ReqHisZyBillVo param = new ReqHisZyBillVo();
        param.setZyRegisterId(zyRegisterId);
        List<RespHisZyBillVo> zyBillVos = this.wrapperHisRemoteService.getZYFeeInfosByFRegisterId(param);
        ArrayList arrayList = new ArrayList();
        if (zyBillVos != null && zyBillVos.size() > 0) {
            for (RespHisZyBillVo billVo : zyBillVos) {
                RespHisZyBillVo testVo = getSuitableVo(billVo, beginDate, endDate);
                if (testVo != null) {
                    arrayList.add(testVo);
                }
            }
        }
        Map<String, Object> rt2 = new HashMap<>();
        rt2.put("inHospitalInfo", vo);
        rt2.put("data", arrayList);
        rt2.put("patient", inHospitalInfo.get("patient"));
        return rt2;
    }

    public RespHisZyBillVo getSuitableVo(RespHisZyBillVo vo, String beginDate, String endDate) {
        String businessDate = vo.getBusinessDate();
        if (StrUtil.isEmpty(businessDate)) {
            return null;
        }
        if (StrUtil.isNotEmpty(beginDate)) {
            Integer result = DateUtils.compareDate(businessDate, beginDate);
            if (result.intValue() == -1) {
                return null;
            }
        }
        if (StrUtil.isNotEmpty(endDate)) {
            Integer result2 = DateUtils.compareDate(businessDate, endDate);
            if (result2.intValue() == 1) {
                return null;
            }
        }
        return vo;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public InpatientRecord getRecordByOutTradeNo(String outTradeNo) {
        QueryWrapper<InpatientRecord> queryWrapper = new QueryWrapper<>();
        (queryWrapper.lambda().eq(InpatientRecord::getOutTradeNo, outTradeNo)).last(" order by id desc limit 1");
        return getOne(queryWrapper);
    }
}
