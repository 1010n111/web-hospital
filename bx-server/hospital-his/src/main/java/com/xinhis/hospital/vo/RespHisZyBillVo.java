package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;

@Data
public class RespHisZyBillVo implements Serializable {
    private String itemName;
    private String itemSpec;
    private String itemUnit;
    private BigDecimal itemPrice;
    private int count;
    private BigDecimal totalFee;
    private String execGroupName;
    private String itemType;
    private String businessDate;

}