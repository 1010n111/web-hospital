package com.hospital.server.service.weapp;

import cn.hutool.core.date.DateUtil;
import com.alibaba.fastjson.JSON;
import com.hospital.server.model.Patient;
import com.hospital.server.vo.RespGetLisResultsInfosVo;
import com.hospital.server.vo.app.TestCovid19ControllerVO;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author huangguochao
 * @date 2022/2/9 11:23 PM
 * @apiNote
 */
@Slf4j
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.MOCK)
class TestCovid19ServiceTest {

    @Resource
    private TestCovid19Service testCovid19Service;

    /**
     * testGetCovid19TestType 方法。
     */
    @Test
    public void testGetCovid19TestType(){
        log.info(JSON.toJSONString(testCovid19Service.getCovid19TestType(Integer.valueOf("1"), 2)));
    }

    /**
     * testRegistCovid19 方法。
     */
    @Test
    public void testRegistCovid19(){
        Patient patient = new Patient();
        patient.setName("测试病人2");
        patient.setSex(0);
        patient.setCardNo("410482196808111200");
        patient.setMobile("1325445");
        patient.setAddress("测试地址1");
        BigDecimal regFee = new BigDecimal("0");
        regFee = BigDecimal.valueOf(30);
        testCovid19Service.registCovid19(patient, regFee, "ef8dd91f-fc02-4b64-8cc7-455e25d06944", "e03dac0c-1334-46d0-a67f-4552c724484a", "33453");
    }

    /**
     * testCreate 方法。
     */
    @Test
    public void testCreate(){
        String json = "{\n" +
                "    \"FCalcFlag\":2,\n" +
                "    \"FFeeItemID\":\"e03dac0c-1334-46d0-a67f-4552c724484a\",\n" +
                "    \"FItemCheckTypeId\":0,\n" +
                "    \"FItemClassTypeId\":11,\n" +
                "    \"FItemId\":\"ef8dd91f-fc02-4b64-8cc7-455e25d06944\",\n" +
                "    \"FItemSampleTubeType\":0,\n" +
                "    \"FItemTypeID\":\"42b7e921-2a90-4351-8c8f-c2585e58edd1\",\n" +
                "    \"FName\":\"新型冠状病毒核酸检测（标本单采）\",\n" +
                "    \"FNumber\":\"00004801\",\n" +
                "    \"FPrice\":38.38,\n" +
                "    \"FUnit\":\"次\",\n" +
                "    \"FValid\":false\n" +
                "}";
        // String json = "{\"FCalcFlag\":2,\"FFeeItemID\":\"e251bb7e-de3b-42a1-be92-cfc5db116635\",\"FItemCheckTypeId\":0,\"FItemClassTypeId\":11,\"FItemId\":\"be4120c5-cf53-44cc-bf04-2d3ff8c66915\",\"FItemSampleTubeType\":0,\"FItemTypeID\":\"42b7e921-2a90-4351-8c8f-c2585e58edd1\",\"FName\":\"新型冠状病毒核酸检测（标本混采）\",\"FNumber\":\"00004802\",\"FPrice\":10,\"FUnit\":\"次\",\"FValid\":false}";

        String userId = "25";
        String openid = "oXgwD6QHG6q_CQgaCMxN9gZwruJI";
        TestCovid19ControllerVO.CreateReq req = JSON.parseObject(json, TestCovid19ControllerVO.CreateReq.class);
        TestCovid19ControllerVO.PaymentRes paymentRes = testCovid19Service.create(Integer.valueOf(userId), openid, "weapp", req, "127.0.0.1");
        log.info(JSON.toJSONString(paymentRes));
    }

    /**
     * testGetCovidOrderDetail 方法。
     */
    @Test
    public void testGetCovidOrderDetail(){
        String orderId = "4f6e2adc9e454a49bbdcb88d0eab8fde";
        TestCovid19ControllerVO.CovidOrderRes res = testCovid19Service.getCovidOrderDetail(orderId);
        log.info(JSON.toJSONString(res));
    }

    @Test
    void getCovid19ResultsInfos() {
        Integer patienId = 17;

        Date beginDate = DateUtil.parse("20220101", "yyyyMMdd");
        Date endDate = DateUtil.parse("20220227", "yyyyMMdd");
        Map<String, Object> data = testCovid19Service.getCovid19ResultsInfos(Integer.valueOf("27"), null, beginDate, endDate);
        log.info(JSON.toJSONString(data));
    }

    @Test
    void getCovidOrderList() {
        Map<String, Object> data = testCovid19Service.getCovidOrderList(Integer.valueOf("1"), null);
        log.info(JSON.toJSONString(data));
    }
}
