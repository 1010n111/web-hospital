package com.xinhis.hospital.service.weapp;

import com.xinhis.hospital.model.vo.HisRefundVo;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

import java.math.BigDecimal;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author huangguochao
 * @date 2022/2/15 2:34 PM
 * @apiNote
 */
@Slf4j
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.MOCK)
class HisRefundServiceTest {

    @Resource
    private HisRefundService hisRefundService;

    @Test
    void patientRefund() throws Exception {
        HisRefundVo hisRefundVo = new HisRefundVo();
        hisRefundVo.setPayRecordId("af4749e810d94747a97a27b687c20ba6");
        hisRefundVo.setRefundAmount(BigDecimal.valueOf(10));
        String result = hisRefundService.patientRefund(hisRefundVo);
        System.out.println(result);
    }
}
