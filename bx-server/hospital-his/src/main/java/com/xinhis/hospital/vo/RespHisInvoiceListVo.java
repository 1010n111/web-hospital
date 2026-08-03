package com.xinhis.hospital.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

@Data
public class RespHisInvoiceListVo {

    @JsonProperty("CheckoutId")
    private String CheckoutId;

    @JsonProperty("CheckoutBillNo")
    private String CheckoutBillNo;

    @JsonProperty("CheckoutDate")
    private String CheckoutDate;

    @JsonProperty("CheckoutAmount")
    private String CheckoutAmount;

    @JsonProperty("Url")
    private String Url;

}