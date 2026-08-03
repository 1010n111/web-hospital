package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * HIS 预约住院请求 VO，包含患者身份、联系方式和申请人信息。
 */
@Data
public class ReqHisAppointmentZyVo implements Serializable {
    private String deptId;
    private String date;
    private String name;
    private String sex;
    private String cardType;
    private String cardNo;
    private String mobile;
    private String address;
    private String email;
    private String createUserID;

}
