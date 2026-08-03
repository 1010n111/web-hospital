package com.hospital.server.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

/**
 * 医生排班和号源查询请求 DTO，字段名保持 HIS 接口约定的大驼峰格式。
 */
@Data
public class DoctorPlanDTO {

    /** HIS 医生标识。 */
    @JsonProperty("DoctorHisId")
    private String DoctorHisId;

    /** 查询开始日期。 */
    @JsonProperty("StartDate")
    private String StartDate;

    /** 查询结束日期。 */
    @JsonProperty("EndDate")
    private String EndDate;

    /** HIS 科室标识。 */
    @JsonProperty("DepartmentHisId")
    private String DepartmentHisId;

}
