package com.xinhis.hospital.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 医生信息参数视图对象。
 */
@Data
public class DoctorVo implements Serializable {
    /** 医生编号。 */
    private Integer id;

    /** 医生姓名。 */
    private String doctorName;

    /** 性别。 */
    private String sex;

    /** 职称。 */
    private String professionalTitle;

    /** 参加工作日期。 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date workDate;

    /** 擅长领域。 */
    private String speciality;

    /** 医生头像地址。 */
    private String imageUrl;

    /** 毕业院校。 */
    private String school;

    /** 状态。 */
    private Integer status;

    /** 是否特需医生。 */
    private Integer special;

    /** 医生简介。 */
    private String introduction;

    /** 排序号。 */
    private Integer iseq;

}
