package com.hospital.server.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class ReqHisInvoiceVo {

    @JsonProperty("CheckoutId")
    private String CheckoutId;

}