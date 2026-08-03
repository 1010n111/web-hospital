package com.xinhis.hospital.vo;

import lombok.Data;

import java.math.BigDecimal;

@Data
public class RespHisExamReportVo {
    private String appointmentDate;
    private String name;
    private String packageName;
    private String registerId;
    private String registerNumber;
    private String status;
    private String examDate;
    private BigDecimal totalFee;
    private String pafPath;

}