package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;

@Data
public class ReqHisZyPaymentVo implements Serializable {
    private String zyRegisterId;
    private String admissionNum;
    private String payModel;
    private BigDecimal payAmt;
    private String orderId;
    private String createUserID;

}