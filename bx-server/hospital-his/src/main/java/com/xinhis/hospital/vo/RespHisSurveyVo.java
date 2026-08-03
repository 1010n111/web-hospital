package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;

@Data
public class RespHisSurveyVo implements Serializable {
    public String inspectId;
    public String inspectName;
    public String inspectTime;
    public String inspectStatus;
    public String reportTime;
    public String examTime;
    public String deptCode;
    public String deptName;
    public String doctorCode;
    public String doctorName;
    public String exeDeptCode;
    public String exeDeptName;

}