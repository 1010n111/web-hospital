package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;

@Data
public class RespHisRisDetailVo implements Serializable {
    private String checkId;
    private String checkName;
    private String deptName;
    private String doctorName;
    private String reportTime;
    private String checkPart;
    private String checkMethod;
    private String checkSituation;
    private String option;
    private String imageTips;

}