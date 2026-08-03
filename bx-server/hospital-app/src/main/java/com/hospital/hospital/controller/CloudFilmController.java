package com.hospital.server.controller;

import com.hospital.server.base.AjaxResult;
import com.hospital.server.config.security.User;
import com.hospital.server.core.SecurityUtils;
import com.hospital.server.model.Patient;
import com.hospital.server.service.weapp.CloudFilmService;
import com.hospital.server.service.weapp.PatientService;
import com.hospital.server.vo.CardNoPageVO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class CloudFilmController {
    private static final Logger log = LoggerFactory.getLogger(CloudFilmController.class);

    @Autowired
    private PatientService patientService;

    @Autowired
    private CloudFilmService cloudFilmService;

    /**
     * 查询当前用户绑定患者的云胶片列表。
     */
    @PostMapping({"/api/cloud-film/getImageList"})
    public Object list(@RequestBody CardNoPageVO cardNoVO) {
        log.info("请求/api/cloud-film/getImageList，patientId:{}", cardNoVO == null ? null : cardNoVO.getPatientId());
        if (cardNoVO.getPatientId() == null || cardNoVO.getPatientId().intValue() <= 0) {
            log.warn("云胶片列表查询失败，就诊人参数错误，patientId:{}", cardNoVO == null ? null : cardNoVO.getPatientId());
            return AjaxResult.error("就诊人错误！！");
        }
        Patient patient = this.patientService.getById(cardNoVO.getPatientId());
        if (patient == null) {
            log.warn("云胶片列表查询失败，就诊人不存在，patientId:{}", cardNoVO.getPatientId());
            return AjaxResult.error("就诊人不存在！！");
        }
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        if (!userId.equals(patient.getUserId())) {
            log.warn("云胶片列表查询失败，就诊人归属不匹配，userId:{}，patientId:{}", userId, cardNoVO.getPatientId());
            return AjaxResult.error("就诊人不属于您！！");
        }
        cardNoVO.setCardNo(patient.getCardNo());
        log.info("云胶片列表查询校验通过，userId:{}，patientId:{}", userId, cardNoVO.getPatientId());
        return this.cloudFilmService.getPageListTest(cardNoVO);
    }

    /**
     * 云胶片测试查询接口。
     */
    @PostMapping({"/api/cloud-film/getImageListCs"})
    public Object listTest(@RequestBody CardNoPageVO cardNoVO) {
        log.info("请求/api/cloud-film/getImageListCs，patientId:{}", cardNoVO == null ? null : cardNoVO.getPatientId());
        return this.cloudFilmService.getPageListTest(cardNoVO);
    }
}
