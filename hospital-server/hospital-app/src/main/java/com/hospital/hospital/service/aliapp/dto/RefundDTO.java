package com.hospital.server.service.aliapp.dto;

import lombok.Data;

@Data
public class RefundDTO {
    private String tradeNo;
    private String outTradeNo;
    private String refundOutTradeNo;
    private String refundAmount;
    private String outRequestNo;

}