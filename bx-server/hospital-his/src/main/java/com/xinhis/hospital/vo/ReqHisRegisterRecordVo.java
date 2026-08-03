package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;

@Data
public class ReqHisRegisterRecordVo implements Serializable {
    private String cardNo;
    private String beginDate;
    private String endDate;
    private int patientFrom;

}