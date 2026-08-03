package com.xinhis.hospital.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class DoctorRegisterPlan {

    @JsonProperty("DepartmentHisId")
    private String DepartmentHisId;

    @JsonProperty("DepartmentName")
    private String DepartmentName;

    @JsonProperty("DoctorHisId")
    private String DoctorHisId;

    @JsonProperty("DoctorName")
    private String DoctorName;

    @JsonProperty("DoctorsessTypeCode")
    private String DoctorsessTypeCode;

    @JsonProperty("DoctorsessType")
    private String DoctorsessType;

    @JsonProperty("Date")
    private String Date;

    @JsonProperty("StartTime")
    private String StartTime;

    @JsonProperty("EndTime")
    private String EndTime;

    @JsonProperty("AmOrPm")
    private String AmOrPm;

    @JsonProperty("Status")
    private Integer Status;

    @JsonProperty("DoctorsessTypeId")
    private String DoctorsessTypeId;

}