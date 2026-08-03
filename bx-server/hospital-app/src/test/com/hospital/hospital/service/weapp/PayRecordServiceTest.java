package com.hospital.server.service.weapp;

import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author huangguochao
 * @date 2022/2/11 3:20 PM
 * @apiNote
 */
@Slf4j
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.MOCK)
class PayRecordServiceTest {
    @Resource
    private PayRecordService payRecordService;

    /**
     * testPaymentCallbackHandle 方法。
     */
    @Test
    public void testPaymentCallbackHandle(){
        String typeId = "WEPAY";
        Integer payRecordId = 2;
        String transactionId = "ddb0166ebb0b46f4a428d320a1c392ed";
        Date paymentSucceedDate = null;
        try {
            paymentSucceedDate = new SimpleDateFormat("yyyyMMddHHmmss").parse("20220211152421");
        } catch (ParseException e) {
            e.printStackTrace();
        }
        Integer serviceTypeTargetId = 1;
        payRecordService.paymentCallbackHandle(typeId, payRecordId, transactionId, paymentSucceedDate, serviceTypeTargetId);
    }

    @Test
    void paymentAliCheck() {
        Integer payRecordId = 239570;
        payRecordService.paymentAliCheck(payRecordId);
    }
}
