package com.xinhis.hospital.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class ReqHisInvoiceVo {

    @JsonProperty("CheckoutId")
    private String CheckoutId;

}