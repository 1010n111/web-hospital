package com.hospital.server.model.vo;

import lombok.Data;

import java.math.BigDecimal;

/**
 * HIS退款业务视图。
 */
@Data
public class HisRefundVo {
    /** 支付记录编号。 */
    private String payRecordId;
    /** 退款金额。 */
    private BigDecimal refundAmount;

}
