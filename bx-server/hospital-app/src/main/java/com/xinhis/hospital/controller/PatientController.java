package com.xinhis.hospital.controller;

import com.xinhis.hospital.config.security.User;
import com.xinhis.hospital.config.servlet.RequestHelper;
import com.xinhis.hospital.config.servlet.ResponseHelper;
import com.xinhis.hospital.core.PaginationResult;
import com.xinhis.hospital.core.SecurityUtils;
import com.xinhis.hospital.model.Patient;
import com.xinhis.hospital.model.SysDictData;
import com.xinhis.hospital.model.vo.PatientControllerVO;
import com.xinhis.hospital.model.vo.PatientRelationshipVo;
import com.xinhis.hospital.service.weapp.PatientService;
import com.xinhis.hospital.utils.DictUtils;
import io.gitee.chemors.secure.ext.annotations.Desensitization;
import org.apache.poi.ss.formula.functions.T;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@RestController
public class PatientController {
    private static final Logger log = LoggerFactory.getLogger(PatientController.class);
    private final PatientService patientService;

    public PatientController(PatientService patientService) {
        this.patientService = patientService;
    }

    /**
     * 分页查询当前用户就诊人列表。
     */
    @GetMapping({"/api/patient/list"})
    public Object list(RequestHelper request) {
        Integer pageIndex = request.getPageIndex();
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        log.info("请求/api/patient/list，userId:{}，pageIndex:{}", userId, pageIndex);
        PaginationResult<Patient> data = this.patientService.list(userId, pageIndex);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询当前用户全部就诊人。
     */
    @GetMapping({"/api/patient/list_all"})
    public Object listAll(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        log.info("请求/api/patient/list_all，userId:{}", userId);
        List<Patient> data = this.patientService.listAll(userId);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 创建就诊人档案。
     */
    @PostMapping({"/api/patient/create"})
    public Object create(@RequestBody PatientControllerVO.Create dto) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        log.info("请求/api/patient/create，userId:{}", userId);
        this.patientService.create(userId, dto);
        log.info("就诊人创建完成，userId:{}", userId);
        return ResponseHelper.succeed();
    }

    /**
     * 发送就诊人绑定短信验证码。
     */
    @PostMapping({"/api/patient/sendSms"})
    public Object sendSms(@RequestBody PatientControllerVO.Create dto) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        log.info("请求/api/patient/sendSms，userId:{}", userId);
        int isSend = this.patientService.sendSms(dto);
        log.info("就诊人短信发送处理完成，userId:{}，result:{}", userId, Integer.valueOf(isSend));
        if (isSend == 2) {
            ResponseHelper<T> responseHelper = new ResponseHelper<>();
            responseHelper.codeAndMsg(100000, "填写的姓名和身份证号与医院绑定的不一致，请填写正确的姓名和身份证号！");
            return responseHelper;
        }
        if (isSend == 3) {
            ResponseHelper<T> responseHelper2 = new ResponseHelper<>();
            responseHelper2.codeAndMsg(100000, "填写的手机号与医院绑定的手机号不一致，请填写正确的手机号！");
            return responseHelper2;
        }
        if (isSend == 0) {
            ResponseHelper<T> responseHelper3 = new ResponseHelper<>();
            responseHelper3.codeAndMsg(100000, "短信验证码发送失败，请稍后重试！");
            return responseHelper3;
        }
        return ResponseHelper.succeed();
    }

    /**
     * 更新就诊人档案。
     */
    @PostMapping({"/api/patient/update"})
    public Object update(@RequestBody PatientControllerVO.Update dto) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        log.info("请求/api/patient/update，userId:{}", userId);
        this.patientService.update(userId, dto);
        log.info("就诊人更新完成，userId:{}", userId);
        return ResponseHelper.succeed();
    }

    /**
     * 查询脱敏后的就诊人详情。
     */
    @GetMapping({"/api/patient/detail"})
    public Object detail(RequestHelper request) {
        Integer id = request.getInteger("id", null);
        log.info("请求/api/patient/detail，patientId:{}", id);
        Patient patient = this.patientService.detail(id);
        return ResponseHelper.succeed().data(patient);
    }

    /**
     * 查询未脱敏就诊人详情。
     */
    @GetMapping({"/api/patient/detailNotDesensitized"})
    public Object detailNotDesensitized(RequestHelper request) {
        Integer id = request.getInteger("id", null);
        log.info("请求/api/patient/detailNotDesensitized，patientId:{}", id);
        Patient patient = this.patientService.detail(id);
        return ResponseHelper.succeed().data(patient);
    }

    /**
     * 查询就诊人深度详情。
     */
    @Desensitization
    @GetMapping({"/api/patient/deep/detail"})
    public Object deepDetail(RequestHelper request) {
        Integer id = request.getInteger("id", null);
        log.info("请求/api/patient/deep/detail，patientId:{}", id);
        Map<String, Object> patient = this.patientService.deepDetail(id);
        return ResponseHelper.succeed().data(patient);
    }

    /**
     * 删除当前用户名下就诊人。
     */
    @GetMapping({"/api/patient/delete"})
    public Object delete(RequestHelper request) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer id = request.getInteger("id", null);
        log.info("请求/api/patient/delete，userId:{}，patientId:{}", userId, id);
        this.patientService.delete(userId, id);
        log.info("就诊人删除完成，userId:{}，patientId:{}", userId, id);
        return ResponseHelper.succeed();
    }

    /**
     * 检查当前用户是否已有就诊人档案。
     */
    @GetMapping({"/api/patient/check/archive"})
    public Object checkArchive() {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Integer patientNum = Integer.valueOf(this.patientService.checkPatientForUser(userId));
        log.info("请求/api/patient/check/archive，userId:{}，patientNum:{}", userId, patientNum);
        if (patientNum.intValue() > 0) {
            return ResponseHelper.succeed().data(true);
        }
        return ResponseHelper.succeed().data(false);
    }

    /**
     * 通过手机号查询就诊人。
     */
    @GetMapping({"/api/patient/get/byPhoneNum"})
    public Object getPatientByPhone(RequestHelper request) {
        String phoneNum = request.getString("phoneNum", "");
        log.info("请求/api/patient/get/byPhoneNum");
        Patient patient = this.patientService.getPatientByPhone(phoneNum);
        return ResponseHelper.succeed().data(patient);
    }

    /**
     * 查询就诊人与用户关系字典。
     */
    @GetMapping({"/api/patient/relationship-dict"})
    public Object getPatientRelationshipDict() {
        log.info("请求/api/patient/relationship-dict");
        List<SysDictData> sysDictDataList = DictUtils.getDictCache("sys_patient_relationship");
        if (null == sysDictDataList || sysDictDataList.isEmpty()) {
            sysDictDataList = this.patientService.getRelationshipList();
            DictUtils.setDictCache("sys_patient_relationship", sysDictDataList);
        }
        ArrayList arrayList = new ArrayList();
        sysDictDataList.forEach(sysDictData -> {
            PatientRelationshipVo patientRelationshipVo = new PatientRelationshipVo();
            patientRelationshipVo.setText(sysDictData.getDictLabel());
            patientRelationshipVo.setVal(Integer.valueOf(sysDictData.getDictValue()));
            arrayList.add(patientRelationshipVo);
        });
        return ResponseHelper.succeed().data(arrayList);
    }

    /**
     * 查询证件类型字典。
     */
    @GetMapping({"/api/patient/cardType"})
    public Object getCardType() {
        log.info("请求/api/patient/cardType");
        return ResponseHelper.succeed().data(this.patientService.getCardTypeList());
    }
}
