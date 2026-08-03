package com.xinhis.hospital.service.weapp;

import cn.hutool.core.date.DateUtil;
import com.alibaba.fastjson.JSON;
import com.xinhis.hospital.core.PaginationResult;
import com.xinhis.hospital.model.Patient;
import com.xinhis.hospital.model.vo.RegisterRecordListItem;
import com.xinhis.hospital.vo.app.RegisterRecordControllerVO;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

import java.util.Date;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author huangguochao
 * @date 2022/2/11 11:23 PM
 * @apiNote
 */
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.MOCK)
class PatientServiceTest {
    @Resource
    private PatientService patientService;
    @Resource
    private RegisterRecordService registerRecordService;

    @Test
    void listAll() {
        patientService.listAll(Integer.valueOf("4"));
    }

    @Test
    void checkPatientForUser() {
        int num = patientService.checkPatientForUser(Integer.valueOf("24"));
        System.out.println(num);
    }

    @Test
    void list() {
        PaginationResult<Patient> result =  patientService.list(Integer.valueOf("26"), 1);
        System.out.println(JSON.toJSONString(result));
    }

    @Test
    void testSecurity(){
        Map result = registerRecordService.list(Integer.valueOf("90"), DateUtil.parse("2022-11-06", "yyyy-MM-dd"), DateUtil.parse("2022-12-06", "yyyy-MM-dd"), 0, null);
        System.out.println(JSON.toJSONString(result));
    }
}
