package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;

@Data
public class CardNoPageVO implements Serializable {
    private String cardNo;
    private String beginDate;
    private String endDate;
    private Integer pageNo;
    private Integer pageSize;
    private Integer patientId;

    public CardNoPageVO() {
        this.pageNo = 1;
        this.pageSize = 10;
    }

    public CardNoPageVO(final String cardNo, final String beginDate, final String endDate, final Integer pageNo, final Integer pageSize, final Integer patientId) {
        this.pageNo = 1;
        this.pageSize = 10;
        this.cardNo = cardNo;
        this.beginDate = beginDate;
        this.endDate = endDate;
        this.pageNo = pageNo;
        this.pageSize = pageSize;
        this.patientId = patientId;
    }

}