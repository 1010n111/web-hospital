package com.xinhis.hospital.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.math.BigDecimal;

@Data
public class DoctorRegisterSource {

    @JsonProperty("Uniqueidentifier")
    private String Uniqueidentifier;

    @JsonProperty("DepartmentHisId")
    private String DepartmentHisId;

    @JsonProperty("DepartmentName")
    private String DepartmentName;

    @JsonProperty("DoctorHisId")
    private String DoctorHisId;

    @JsonProperty("DoctorName")
    private String DoctorName;

    @JsonProperty("ScheduleDate")
    private String ScheduleDate;

    @JsonProperty("AmOrPm")
    private String AmOrPm;

    @JsonProperty("StartTime")
    private String StartTime;

    @JsonProperty("EndTime")
    private String EndTime;

    @JsonProperty("SequenceNums")
    private String SequenceNums;

    @JsonProperty("TotalNums")
    private Integer TotalNums;

    @JsonProperty("RemainCanUse")
    private Integer RemainCanUse;

    @JsonProperty("DoctorTypeCode")
    private String DoctorTypeCode;

    @JsonProperty("DoctorType")
    private String DoctorType;

    @JsonProperty("Fee")
    private BigDecimal Fee;

    @JsonProperty("RegFee")
    private BigDecimal RegFee;

    @JsonProperty("CheckupFee")
    private BigDecimal CheckupFee;

    @JsonProperty("ServiceFee")
    private BigDecimal ServiceFee;

    @JsonProperty("OtherFee")
    private BigDecimal OtherFee;

}