package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;

@Data
public class RespHisSurveyDetailVo implements Serializable {
    public String reportId;
    public String resultId;
    public String itemName;
    public String itemCName;
    public String result;
    public String unit;
    public String tip;
    public String refRange;
    public String seqOrder;

}