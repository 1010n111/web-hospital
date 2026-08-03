package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.List;

@Data
public class RespHisMzYjDetailVo implements Serializable {
    private String feeBillId;
    private String billNo;
    private String billTime;
    private String registerId;
    private BigDecimal famt;
    private String itemTypeCode;
    private String itemTypeName;
    private List<RespHisMzYjItemVo> children;

}