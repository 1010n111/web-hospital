package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;

@Data
public class RespHisRegisterVo implements Serializable {
    private String registerId;
    private String patientMZNo;

}