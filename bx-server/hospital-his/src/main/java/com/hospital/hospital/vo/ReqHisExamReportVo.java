package com.hospital.server.vo;

import lombok.Data;

@Data
public class ReqHisExamReportVo {
    private String cardNo;
    private String beginDate;
    private String endDate;

}