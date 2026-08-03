package com.xinhis.hospital.service.weapp;

import com.alibaba.fastjson.JSON;
import com.github.binarywang.wxpay.bean.request.WxPayRefundRequest;
import com.github.binarywang.wxpay.bean.result.WxPayRefundResult;
import com.github.binarywang.wxpay.exception.WxPayException;
import com.github.binarywang.wxpay.service.impl.WxPayServiceImpl;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.utils.IpUtils;
import com.xinhis.hospital.vo.RespHisSurveyDetailVo;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author huangguochao
 * @date 2022/2/11 9:48 PM
 * @apiNote
 */
@Slf4j
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.MOCK)
class CheckResultServiceTest {
    @Resource
    private CheckResultService checkResultService;

    @Autowired
    private WxPayServiceImpl wxPayService;

    @Test
    void getByIp() throws WxPayException {

        if (!IpUtils.internalIp("192.167.74.170")) {
            log.info("非法请求~");
        }

    }
    @Test
    void getByIDCard() throws WxPayException {
        WxPayRefundRequest request = new WxPayRefundRequest();
        request.setOutRefundNo("T" + "042ba8ac10a14989a43e5ea68ef2c2be");
        request.setOutTradeNo("042ba8ac10a14989a43e5ea68ef2c2be");
        request.setTotalFee(600);
        request.setRefundFee(600);
        request.setNotifyUrl("");
        WxPayRefundResult result = wxPayService.refund(request);

        if (result == null || !"SUCCESS".equals(result.getResultCode())) {
            System.out.println("微信退款申请失败! {}"+JSON.toJSONString(result));
            throw new CustomException("微信退款申请失败~");
        }
    }
    @Test
    void testDetail() {
        List<RespHisSurveyDetailVo> data = checkResultService.detail("123335");
        log.info(JSON.toJSONString(data));
    }

}
