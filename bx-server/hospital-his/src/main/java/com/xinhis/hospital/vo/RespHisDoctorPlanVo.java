package com.xinhis.hospital.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 获取医生排班信息返回参数
 */
@Data
@NoArgsConstructor
public class RespHisDoctorPlanVo {

    @JsonProperty("AmOrPm")
    private String amOrPm;

    @JsonProperty("Date")
    private String date;

    @JsonProperty("DepartmentHisId")
    private String departmentHisId;

    @JsonProperty("DepartmentName")
    private String departmentName;

    @JsonProperty("DoctorHisId")
    private String doctorHisId;

    @JsonProperty("DoctorName")
    private String doctorName;

    @JsonProperty("DoctorsessType")
    private String doctorsessType;

    @JsonProperty("DoctorsessTypeCode")
    private String doctorsessTypeCode;

    @JsonProperty("DoctorsessTypeId")
    private String doctorsessTypeId;

    @JsonProperty("EndTime")
    private String endTime;

    @JsonProperty("HospitalBranchHisId")
    private String hospitalBranchHisId;

    @JsonProperty("StartTime")
    private String startTime;

    @JsonProperty("Status")
    private String status;
}
