package com.xinhis.hospital.service;

import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author huangguochao
 * @date 2022/2/14 10:26 PM
 * @apiNote
 */
@Slf4j
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.MOCK)
class DoctorServiceTest {

    @Resource
    private DoctorService doctorService;

    @Test
    void testSyncHis() {
        doctorService.syncHis();
    }
}
