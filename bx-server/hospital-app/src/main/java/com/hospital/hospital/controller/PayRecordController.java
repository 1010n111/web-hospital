package com.hospital.server.controller;

import com.github.binarywang.wxpay.bean.notify.WxPayNotifyResponse;
import com.hospital.server.config.servlet.RequestHelper;
import com.hospital.server.config.servlet.ResponseHelper;
import com.hospital.server.service.weapp.PayRecordService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.PrintWriter;

@RestController
public class PayRecordController {
    private static final Logger log = LoggerFactory.getLogger(PayRecordController.class);
    private final PayRecordService payRecordService;

    public PayRecordController(PayRecordService payRecordService) {
        this.payRecordService = payRecordService;
    }

    /**
     * 处理微信支付回调。
     */
    @RequestMapping({"/api/pay_record/payment_wx_callback"})
    public Object paymentWxCallback(HttpServletRequest request) {
        try {
            log.info("收到微信支付回调");
            this.payRecordService.paymentWxCallback(request);
            log.info("微信支付回调处理完成");
            return WxPayNotifyResponse.success("OK");
        } catch (Exception e) {
            log.error("微信支付回调处理异常", e);
            return WxPayNotifyResponse.fail(e.getMessage());
        }
    }

    /**
     * 处理微信退款回调。
     */
    @RequestMapping({"/api/pay_record/refund_wx_callback/{payRecordId}"})
    public Object refundWxCallback(HttpServletRequest request, @PathVariable("payRecordId") Integer payRecordId) {
        log.info("收到微信退款回调，payRecordId:{}", payRecordId);
        this.payRecordService.refundWxCallback(request, payRecordId);
        log.info("微信退款回调处理完成，payRecordId:{}", payRecordId);
        return WxPayNotifyResponse.success("OK");
    }

    /**
     * 主动查询微信支付状态。
     */
    @GetMapping({"/api/pay_record/payment_wx_check"})
    public Object paymentWxCheck(RequestHelper request) {
        Integer payRecordId = request.getInteger("payRecordId", null);
        boolean data = this.payRecordService.paymentWxCheck(payRecordId);
        log.info("微信支付主动查询完成，payRecordId:{}，result:{}", payRecordId, Boolean.valueOf(data));
        return ResponseHelper.succeed().data(Boolean.valueOf(data));
    }

    /**
     * 主动查询支付宝支付状态。
     */
    @GetMapping({"/api/pay_record/payment_ali_check"})
    public Object paymentAliCheck(RequestHelper request) {
        log.info("请求/api/pay_record/payment_ali_check接口");
        Integer payRecordId = request.getInteger("payRecordId", null);
        log.info("payRecordId==>{}", payRecordId);
        Boolean data = this.payRecordService.paymentAliCheck(payRecordId);
        log.info("接口/api/pay_record/payment_ali_check返回结果={}", data);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 取消支付记录。
     */
    @GetMapping({"/api/pay_record/payment_cancel"})
    public Object paymentCancel(RequestHelper request) {
        Integer payRecordId = request.getInteger("payRecordId", null);
        log.info("请求/api/pay_record/payment_cancel，payRecordId:{}", payRecordId);
        this.payRecordService.paymentCancel(payRecordId, true);
        log.info("支付记录取消完成，payRecordId:{}", payRecordId);
        return ResponseHelper.succeed();
    }

    /**
     * 处理支付宝支付回调。
     */
    @RequestMapping({"/api/pay_record/paymentAlipayCallback"})
    public void paymentAlipayCallback(HttpServletRequest request, HttpServletResponse response) {
        try {
            log.info("收到支付宝支付回调");
            this.payRecordService.paymentAlipayCallback(request);
            PrintWriter out = response.getWriter();
            out.print("success");
            log.info("支付宝支付回调处理完成");
        } catch (Exception e) {
            log.error("支付宝支付回调处理异常", e);
            throw new RuntimeException(e);
        }
    }
}
