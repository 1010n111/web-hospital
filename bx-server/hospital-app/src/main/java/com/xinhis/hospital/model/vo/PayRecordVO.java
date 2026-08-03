package com.xinhis.hospital.model.vo;

import lombok.Data;

import java.math.BigDecimal;

/**
 * 支付记录视图。
 */
@Data
public class PayRecordVO {
    /**
     * 支付金额。
     */
    private BigDecimal payAmount;
    /**
     * 交易订单号。
     */
    private String outTradeNo;
}
