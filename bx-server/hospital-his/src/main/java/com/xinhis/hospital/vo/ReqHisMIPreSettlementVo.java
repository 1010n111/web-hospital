package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;

@Data
public class ReqHisMIPreSettlementVo implements Serializable {
    private String registerId;
    private String cardNo;
    private String orderId;
    private String payModel;
    private String feeBillId;
    private String payAuthNo;
    private String uldLatlnt;
    private String createUserID;

}