package com.hospital.server.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class ReqHisInvoiceListVo {
    private String userId;

    @JsonProperty("IDCardNumber")
    private String IDCardNumber;

    @JsonProperty("BeginDate")
    private String BeginDate;

    @JsonProperty("EndDate")
    private String EndDate;
    private Integer pageNum;
    private Integer pageSize;

}