package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * HIS 医生基础信息响应 VO。
 */
@Data
public class RespHisDoctorVo implements Serializable {
    /** HIS 科室 ID。 */
    private String his_dept_id;
    /** HIS 医生 ID。 */
    private String his_doctor_id;
    /** 医生姓名。 */
    private String doctor_name;
    /** 性别标识。 */
    private Integer sex;
    /** 出生日期。 */
    private String birthday;
    /** 职称。 */
    private String professional_title;
    /** 参加工作日期。 */
    private Date work_date;
    /** 擅长方向。 */
    private String speciality;
    /** 医生编码。 */
    private String doc_number;
    /** 毕业院校。 */
    private String school;
    /** HIS 状态。 */
    private Integer sts;

}
