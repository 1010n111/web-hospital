package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;

@Data
public class RespHisRegTypesVo implements Serializable {
    private String name;
    private String type_code;
    private BigDecimal register_fee;
    private BigDecimal check_fee;
    private Integer sts;
    private String his_reg_type_id;

}