package com.hospital.server.service;

import com.alibaba.fastjson.JSON;
import com.hospital.server.feign.HisRemoteService;
import com.hospital.server.vo.HisDoctorScheduleDetailVo;
import com.hospital.server.vo.HisDoctorVo;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author huangguochao
 * @date 2022/2/17 2:53 PM
 * @apiNote
 */
@Slf4j
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.MOCK)
class HisRemoteServiceTest {

    @Resource
    private AdminHisRemoteService adminHisRemoteService;

    @Test
    void getDoctors() {
        List<HisDoctorVo> doctorVos =  adminHisRemoteService.getDoctors("13332e83-8d8e-42a3-8796-4206f1409861");
        log.info(JSON.toJSONString(doctorVos));
    }

    @Test
    void getDoctorTodayScheduleDetail(){
        List<HisDoctorScheduleDetailVo> list = adminHisRemoteService.getDoctorTodayScheduleDetail("3533bf42-b78d-4fbb-975a-3c460f9964cd");
        log.info(JSON.toJSONString(list));
    }
}
