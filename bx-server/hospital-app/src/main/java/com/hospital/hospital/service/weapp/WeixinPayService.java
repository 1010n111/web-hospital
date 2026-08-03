package com.hospital.server.service.weapp;

import com.github.binarywang.wxpay.bean.request.WxPayRefundRequest;
import com.github.binarywang.wxpay.bean.result.WxPayRefundResult;
import com.github.binarywang.wxpay.service.impl.WxPayServiceImpl;
import com.hospital.server.exception.CustomException;
import com.hospital.server.model.PayRecord;
import com.hospital.server.model.User;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;

@Service
public class WeixinPayService implements PayService {
    private static final Logger log = LoggerFactory.getLogger(WeixinPayService.class);

    @Autowired
    private WxPayServiceImpl wxPayService;

    @Autowired
    private UserService userService;

    @Override // com.hospital.server.service.weapp.PayService
    public String refund(PayRecord payRecord, BigDecimal refundAmt) throws Exception {
        int totalFee = payRecord.getPayAmount().multiply(BigDecimal.valueOf(100L)).setScale(0).intValue();
        int fee = refundAmt.multiply(BigDecimal.valueOf(100L)).setScale(0).intValue();
        WxPayRefundRequest request = new WxPayRefundRequest();
        request.setOutRefundNo("T" + payRecord.getOutTradeNo());
        request.setOutTradeNo(payRecord.getOutTradeNo());
        request.setTotalFee(Integer.valueOf(totalFee));
        request.setRefundFee(Integer.valueOf(fee));
        request.setNotifyUrl("");
        User user = this.userService.getById(payRecord.getUserId());
        if (user == null) {
            throw new CustomException("用户信息不存在!");
        }
        log.info("开始微信退款，payRecordId:{}，outTradeNo:{}，outRefundNo:{}", payRecord.getId(), payRecord.getOutTradeNo(), request.getOutRefundNo());
        WxPayRefundResult result = this.wxPayService.refund(request);
        if (result == null || !"SUCCESS".equals(result.getResultCode())) {
            String resultCode = result == null ? null : result.getResultCode();
            String errCode = result == null ? null : result.getErrCode();
            String errCodeDes = result == null ? null : result.getErrCodeDes();
            log.error("微信退款申请失败，payRecordId:{}，outTradeNo:{}，outRefundNo:{}，resultCode:{}，errCode:{}，errCodeDes:{}", payRecord.getId(), payRecord.getOutTradeNo(), request.getOutRefundNo(), resultCode, errCode, errCodeDes);
            throw new CustomException("微信退款申请失败~");
        }
        log.info("微信退款申请成功，payRecordId:{}，outTradeNo:{}，outRefundNo:{}，resultCode:{}，errCode:{}，errCodeDes:{}", payRecord.getId(), payRecord.getOutTradeNo(), request.getOutRefundNo(), result.getResultCode(), result.getErrCode(), result.getErrCodeDes());
        return result.getRefundId();
    }
}
