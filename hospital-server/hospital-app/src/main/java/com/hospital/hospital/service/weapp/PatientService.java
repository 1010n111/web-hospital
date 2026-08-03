package com.hospital.server.service.weapp;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.controller.wechat.WechatSendSms;
import com.hospital.server.core.Assert;
import com.hospital.server.core.IntHelper;
import com.hospital.server.core.PaginationResult;
import com.hospital.server.core.StringHelper;
import com.hospital.server.feign.HisRemoteService;
import com.hospital.server.feign.WrapperHisRemoteService;
import com.hospital.server.mapper.PatientMapper;
import com.hospital.server.mapper.SysDictDataMapper;
import com.hospital.server.mapper.UserMapper;
import com.hospital.server.model.Patient;
import com.hospital.server.model.SysDictData;
import com.hospital.server.model.User;
import com.hospital.server.model.vo.PatientControllerVO;
import com.hospital.server.utils.RedisCache;
import com.hospital.server.vo.PatientInfoVo;
import com.hospital.server.vo.ReqPatientInfoVo;
import com.hospital.server.vo.app.CardTypeVo;
import io.gitee.chemors.secure.ext.annotations.Desensitization;
import org.apache.commons.lang3.RandomStringUtils;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.concurrent.TimeUnit;

@Service
public class PatientService extends ServiceImpl<PatientMapper, Patient> {
    private static final Logger log = LoggerFactory.getLogger(PatientService.class);
    private static final Integer DEFAULT_CARD_TYPE = 1;
    private final UserMapper userMapper;
    private final WrapperHisRemoteService wrapperHisRemoteService;
    private final SysDictDataMapper sysDictDataMapper;

    @Autowired
    private RedisCache redisCache;

    @Autowired
    private WechatSendSms wechatSendSms;

    public PatientService(UserMapper userMapper, HisRemoteService hisRemoteService, WrapperHisRemoteService wrapperHisRemoteService, SysDictDataMapper sysDictDataMapper) {
        this.userMapper = userMapper;
        this.wrapperHisRemoteService = wrapperHisRemoteService;
        this.sysDictDataMapper = sysDictDataMapper;
    }

    @Desensitization
    public PaginationResult<Patient> list(Integer userId, Integer pageIndex) {
        if (!IntHelper.isNull(userId)) {
            IPage<Patient> page = this.baseMapper.selectPatientPage(new Page<>(pageIndex.intValue(), 10), userId);
            return PaginationResult.newInstance(Long.valueOf(page.getTotal()), page.getRecords(), pageIndex, 10);
        }
        return PaginationResult.empty(pageIndex, 10);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public Patient create(Integer userId, PatientControllerVO.Create dto) {
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.notNull(dto, "参数内容不能为空");
        User user = this.userMapper.selectById(userId);
        Assert.notNull(user, "用户信息未找到");
        String name = StringUtils.trimToEmpty(dto.getName());
        Assert.hasLength(name, "名字不能为空");
        String cardNo = StringUtils.trimToEmpty(dto.getCardNo());
        Assert.hasLength(cardNo, "证件号码不能为空");
        String mobile = StringUtils.trimToEmpty(dto.getMobile());
        Assert.isTrue(StringHelper.isMobileNumber(mobile), "手机号码有误");
        String email = StringUtils.trimToEmpty(dto.getEmail());
        if (StringUtils.isNotBlank(email)) {
            Assert.isTrue(StringHelper.isEmail(email), "邮箱地址格式错误");
        }
        String redisKey = "SMS_CODE_KEY:" + mobile;
        String cacheCode = this.redisCache.getCacheObject(redisKey);
        if (StringUtils.isNotEmpty(cacheCode)) {
            Assert.isTrue(StringUtils.equals(cacheCode, dto.getSmsCode()), "验证码错误");
        }
        this.redisCache.deleteObject(redisKey);
        LambdaQueryWrapper<Patient> cardNoCountQuery = ((new LambdaQueryWrapper<Patient>().eq(Patient::getUserId, userId)).eq(Patient::getIsDelete, 0)).eq(Patient::getCardNo, cardNo);
        Integer cardNoCount = this.baseMapper.selectCount(cardNoCountQuery);
        Assert.isTrue(cardNoCount.intValue() <= 0, "该身份证就诊人信息已存在");
        Date now = new Date();
        Patient patient = new Patient();
        patient.setUserId(userId);
        patient.setName(name);
        patient.setCardType(Optional.ofNullable(dto.getCardType()).orElse(DEFAULT_CARD_TYPE));
        patient.setCardNo(cardNo);
        patient.setMobile(mobile);
        patient.setMaritalStatus(Optional.ofNullable(dto.getMaritalStatus()).orElse(0));
        patient.setSex(Optional.ofNullable(dto.getSex()).orElse(0));
        patient.setEmail(email);
        patient.setAddress(StringUtils.trimToEmpty(dto.getAddress()));
        patient.setIsDefault(Optional.ofNullable(dto.getIsDefault()).orElse(0));
        if (patient.getIsDefault().intValue() == 1) {
            cancelDefaultPatient(userId);
        }
        patient.setIsDelete(0);
        patient.setCreateBy(user.getNickname());
        patient.setCreateTime(now);
        patient.setUpdateBy(user.getNickname());
        patient.setUpdateTime(now);
        patient.setRelationship(dto.getRelationship());
        this.baseMapper.insert(patient);
        checkDefaultPatient(userId);
        return patient;
    }

    private void checkDefaultPatient(Integer userId) {
        int patientCount = this.baseMapper.countByUserId(userId, 1);
        if (patientCount <= 0) {
            Patient patient = this.baseMapper.selectByLastRecord(userId);
            if (Objects.nonNull(patient)) {
                this.baseMapper.updateToDefaultById(patient.getId());
            }
        }
    }

    private void cancelDefaultPatient(Integer userId) {
        List<Patient> patientList = this.baseMapper.selectAllPatient(userId);
        if (patientList != null && patientList.size() > 0) {
            for (Patient patient : patientList) {
                this.baseMapper.updateToNotDefaultById(patient.getId());
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public void update(Integer userId, PatientControllerVO.Update dto) {
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.notNull(dto, "参数内容不能为空");
        User user = this.userMapper.selectById(userId);
        Assert.notNull(user, "用户信息未找到");
        Integer id = dto.getId();
        Assert.notNull(id, "ID参数不能为空");
        String name = StringUtils.trimToEmpty(dto.getName());
        Assert.hasLength(name, "名字不能为空");
        String cardNo = StringUtils.trimToEmpty(dto.getCardNo());
        Assert.hasLength(cardNo, "身份证号码不能为空");
        String mobile = StringUtils.trimToEmpty(dto.getMobile());
        Assert.isTrue(StringHelper.isMobileNumber(mobile), "手机号码有误");
        String email = StringUtils.trimToEmpty(dto.getEmail());
        if (StringUtils.isNotBlank(email)) {
            Assert.isTrue(StringHelper.isEmail(email), "邮箱地址格式错误");
        }
        Patient patient = this.baseMapper.selectById(id);
        Assert.notNull(patient, "就诊人信息未找到");
        Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到[2]");
        LambdaQueryWrapper<Patient> cardNoCountQuery = (((new LambdaQueryWrapper<Patient>().eq(Patient::getUserId, userId)).eq(Patient::getIsDefault, 0)).eq(Patient::getCardNo, cardNo)).ne(Patient::getId, id);
        Integer cardNoCount = this.baseMapper.selectCount(cardNoCountQuery);
        Assert.isTrue(cardNoCount.intValue() <= 0, "该身份证就诊人信息已存在");
        Date now = new Date();
        patient.setUserId(userId);
        patient.setName(name);
        patient.setCardNo(cardNo);
        patient.setCardType(Optional.ofNullable(dto.getCardType()).orElse(DEFAULT_CARD_TYPE));
        patient.setMobile(mobile);
        patient.setRelationship(dto.getRelationship());
        patient.setMaritalStatus(Optional.ofNullable(dto.getMaritalStatus()).orElse(0));
        patient.setSex(Optional.ofNullable(dto.getSex()).orElse(1));
        patient.setEmail(email);
        patient.setAddress(StringUtils.trimToEmpty(dto.getAddress()));
        patient.setIsDefault(Optional.ofNullable(dto.getIsDefault()).orElse(0));
        if (patient.getIsDefault().intValue() == 1) {
            cancelDefaultPatient(userId);
        }
        patient.setUpdateBy(user.getNickname());
        patient.setUpdateTime(now);
        this.baseMapper.updateById(patient);
        checkDefaultPatient(userId);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public void delete(Integer userId, Integer id) {
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.notNull(id, "ID参数内容不能为空");
        Patient patient = this.baseMapper.selectById(id);
        Assert.notNull(patient, "就诊人信息未找到");
        Assert.isTrue(patient.getUserId().equals(userId), "就诊人信息未找到[2]");
        LambdaUpdateWrapper update = (new LambdaUpdateWrapper<Patient>().eq(Patient::getId, id)).set(Patient::getIsDelete, 1);
        this.baseMapper.update(patient, update);
        checkDefaultPatient(userId);
    }

    @Desensitization
    public List<Patient> listAll(Integer userId) {
        return this.baseMapper.selectAllPatient(userId);
    }

    public Patient detail(Integer id) {
        Assert.notNull(id, "ID参数内容不能为空");
        Patient patient = this.baseMapper.selectById(id);
        return patient;
    }

    @Desensitization
    public Map<String, Object> deepDetail(Integer id) {
        Object patient = detail(id);
        Map<String, Object> result = new HashMap<>();
        result.put("patient", patient);
        return result;
    }

    public int checkPatientForUser(Integer userId) {
        List<Patient> patients = listAll(userId);
        if (patients == null || patients.size() == 0) {
            return 0;
        }
        return patients.size();
    }

    public Patient getPatientByPhone(String phoneNum) {
        QueryWrapper<Patient> queryWrapper = new QueryWrapper<>();
        queryWrapper.lambda().eq(Patient::getMobile, phoneNum);
        List<Patient> patients = list(queryWrapper);
        if (patients != null && patients.size() > 0) {
            return patients.get(0);
        }
        return null;
    }

    public Patient selectSuperDefault(Integer userId) {
        Patient patient = this.baseMapper.selectDefault(userId);
        if (patient != null) {
            return patient;
        }
        return this.baseMapper.selectByLastRecord(userId);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public Patient selectPatientById(Integer id) {
        QueryWrapper<Patient> queryWrapper = new QueryWrapper<>();
        (queryWrapper.lambda().eq(Patient::getId, id)).eq(Patient::getIsDelete, 0);
        return getOne(queryWrapper);
    }

    public List<CardTypeVo> getCardTypeList() {
        List<CardTypeVo> cardTypeVoList = this.wrapperHisRemoteService.getCardTypeList();
        if (cardTypeVoList == null || cardTypeVoList.isEmpty()) {
            return CardTypeVo.LocalTypeList;
        }
        return cardTypeVoList;
    }

    public int sendSms(PatientControllerVO.Create dto) {
        ReqPatientInfoVo io2 = new ReqPatientInfoVo();
        io2.setCredentialsTypeID(Optional.ofNullable(dto.getCardType()).orElse(DEFAULT_CARD_TYPE).intValue());
        io2.setCredentialsNumber(dto.getCardNo());
        List<PatientInfoVo> patientInfoList = this.wrapperHisRemoteService.getPatientInfo(io2);
        int sendSmsFlag = 0;
        if (patientInfoList == null || patientInfoList.isEmpty()) {
            String sendResult = sendSms(dto.getMobile());
            if (!"false".equals(sendResult)) {
                sendSmsFlag = 1;
            }
        } else {
            Iterator<PatientInfoVo> it = patientInfoList.iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                PatientInfoVo patientInfo = it.next();
                if (patientInfo.getMobileNumber().equals(dto.getMobile()) && patientInfo.getName().equals(dto.getName()) && patientInfo.getCredentialsNumber().equals(dto.getCardNo())) {
                    String sendResult2 = sendSms(patientInfo.getMobileNumber());
                    if (!"false".equals(sendResult2)) {
                        sendSmsFlag = 1;
                    } else {
                        sendSmsFlag = 0;
                    }
                } else if (!patientInfo.getMobileNumber().equals(dto.getMobile())) {
                    sendSmsFlag = 3;
                } else if (!patientInfo.getName().equals(dto.getName())) {
                    sendSmsFlag = 2;
                }
            }
        }
        return sendSmsFlag;
    }

    private String sendSms(String mobile) {
        String smsCode = RandomStringUtils.randomNumeric(6);
        this.redisCache.setCacheObject("SMS_CODE_KEY:" + mobile, smsCode, 5, TimeUnit.MINUTES);
        WechatSendSms wechatSendSms = this.wechatSendSms;
        return WechatSendSms.sendSms(mobile, smsCode);
    }

    public List<SysDictData> getRelationshipList() {
        QueryWrapper<SysDictData> queryWrapper = new QueryWrapper<>();
        queryWrapper.lambda().eq(SysDictData::getDictType, "sys_patient_relationship");
        return this.sysDictDataMapper.selectList(queryWrapper);
    }
}
