package com.xinhis.hospital.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.io.Serializable;

@Data
public class ReqHisBookingRegisterVo implements Serializable {

    @JsonProperty("Uniqueidentifier")
    private String uniqueidentifier;
    private String orderId;
    private String deptId;
    private String doctorId;
    private String date;
    private String name;
    private String sex;
    private String cardType;
    private String cardNo;
    private String mobile;
    private String address;
    private String email;
    private String regTypeId;
    private String createUserID;

}