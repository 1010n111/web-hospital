package com.xinhis.hospital.vo;

import lombok.Data;

import java.math.BigDecimal;

@Data
public class RespHisMIPreSettlementVo {
    private String payOrdId;
    private String ordStas;
    private BigDecimal feeSumamt;
    private BigDecimal ownPayAmt;
    private BigDecimal psnAcctPay;
    private BigDecimal fundPay;
    private BigDecimal deposit;

}