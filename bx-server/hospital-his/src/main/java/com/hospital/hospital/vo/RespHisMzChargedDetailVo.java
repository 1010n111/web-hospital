package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.List;

@Data
public class RespHisMzChargedDetailVo implements Serializable {
    private String billNo;
    private String billTime;
    private BigDecimal famt;
    private String feeBillId;
    private String itemTypeCode;
    private String itemTypeName;
    private String registerId;
    private List<ChildrenVo> children;

}