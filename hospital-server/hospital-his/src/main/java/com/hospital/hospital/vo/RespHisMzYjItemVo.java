package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;

@Data
public class RespHisMzYjItemVo implements Serializable {
    private String itemId;
    private String itemName;
    private String itemType;
    private String itemUnit;
    private BigDecimal itemPrice;
    private String itemNum;
    private String itemSpec;
    private BigDecimal itemTotalFee;
    private String feeBillId;

}