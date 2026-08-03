package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;

@Data
public class RespHisDetpDoctorRelationVo implements Serializable {
    private String his_dept_id;
    private String his_doctor_id;

}