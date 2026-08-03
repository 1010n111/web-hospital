package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;

@Data
public class RespHisMzChargedVo implements Serializable {
    private String registerId;
    private String payStatus;
    private String feeBillId;
    private String feeBillDate;
    private String deptName;
    private String doctorName;
    private BigDecimal totalAmt;

}