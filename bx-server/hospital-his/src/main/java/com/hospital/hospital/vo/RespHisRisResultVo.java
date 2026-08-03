package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;

@Data
public class RespHisRisResultVo implements Serializable {
    private String checkId;
    private String checkName;
    private String checkTime;
    private String checkStatus;
    private String reportTime;
    private String examTime;
    private String deptCode;
    private String deptName;
    private String doctorCode;
    private String doctorName;
    private String exeDeptCode;
    private String exeDeptName;
    private String reporter;
    private String auditor;

}