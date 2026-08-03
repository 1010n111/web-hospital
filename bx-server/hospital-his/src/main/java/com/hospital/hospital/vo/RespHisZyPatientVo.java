package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;

/**
 * HIS 住院患者信息响应 VO，包含住院号、余额、床位和科室等信息。
 */
@Data
public class RespHisZyPatientVo implements Serializable {
    private String admissionNum;
    private String name;
    private BigDecimal balance;
    private String bedNo;
    private String deptName;
    private String inDate;
    private BigDecimal totalFee;
    private String wardGroup;
    private String zyRegisterId;
    private int zyState;

}
