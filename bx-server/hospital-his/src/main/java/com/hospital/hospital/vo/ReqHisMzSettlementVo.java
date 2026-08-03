package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;

@Data
public class ReqHisMzSettlementVo implements Serializable {
    private String registerId;
    private String cardNo;
    private String orderId;
    private String payModel;
    private String feeBillId;
    private String createUserID;
    private String miPayAmount;

}