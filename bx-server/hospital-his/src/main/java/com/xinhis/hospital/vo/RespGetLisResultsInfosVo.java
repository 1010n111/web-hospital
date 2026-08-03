package com.xinhis.hospital.vo;

import lombok.Data;

@Data
public class RespGetLisResultsInfosVo {
    private int inspectId;
    private String inspectName;
    private String inspectTime;
    private int inspectStatus;
    private String inspectStatusName;
    private String reportTime;
    private String examTime;
    private String deptCode;
    private String deptName;
    private String doctorCode;
    private String doctorName;
    private String exeDeptCode;
    private String exeDeptName;

}