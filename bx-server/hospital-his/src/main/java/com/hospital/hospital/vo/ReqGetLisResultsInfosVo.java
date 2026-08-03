package com.hospital.server.vo;

import lombok.Data;

@Data
public class ReqGetLisResultsInfosVo {
    private String cardNo;
    private String beginDate;
    private String endDate;
    private int patientFrom;

}