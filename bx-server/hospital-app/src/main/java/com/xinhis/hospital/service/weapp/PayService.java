package com.xinhis.hospital.service.weapp;

import com.xinhis.hospital.model.PayRecord;

import java.math.BigDecimal;

public interface PayService {
    String refund(PayRecord payRecord, BigDecimal refundAmt) throws Exception;
}
