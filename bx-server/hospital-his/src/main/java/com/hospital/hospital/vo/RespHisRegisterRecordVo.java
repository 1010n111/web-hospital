package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;

@Data
public class RespHisRegisterRecordVo implements Serializable {
    private String hisRegRecordId;
    private String deptName;
    private String doctorName;
    private String patientId;
    private String patientName;
    private String visitDate;
    private String regTime;
    private String regTypeName;
    private String patientMZNo;
    private BigDecimal price;
    private String payMode;
    private String status;
    private String source;

}