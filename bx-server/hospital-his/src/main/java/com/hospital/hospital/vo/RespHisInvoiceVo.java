package com.hospital.server.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class RespHisInvoiceVo {

    @JsonProperty("InvoiceType")
    private String InvoiceType;

    @JsonProperty("InvoiceData")
    private String InvoiceData;

}