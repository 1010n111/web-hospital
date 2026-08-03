package com.xinhis.hospital.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 获取医生排班信息请求参数
 */
@Data
@NoArgsConstructor
public class ReqHisDoctorPlanVo {

    @JsonProperty("DoctorHisId")
    private String doctorHisId;

    @JsonProperty("StartDate")
    private String startDate;

    @JsonProperty("EndDate")
    private String endDate;
}
