package com.hospital.server.service.weapp;

import com.hospital.server.model.PayRecord;

import java.math.BigDecimal;

public interface PayService {
    String refund(PayRecord payRecord, BigDecimal refundAmt) throws Exception;
}
