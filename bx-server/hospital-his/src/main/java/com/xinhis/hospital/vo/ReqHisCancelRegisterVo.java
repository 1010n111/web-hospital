package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;

@Data
public class ReqHisCancelRegisterVo implements Serializable {
    private String orderId;
    private String registerId;
    private String payId;
    private String cancelPayId;
    private String createUserID;

}