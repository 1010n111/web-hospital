package com.xinhis.hospital.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

/**
 * HIS 医生信息视图对象。
 */
@Data
public class HisDoctorVo {
    /** HIS 返回的医生主键。 */
    private String id;

    /** 医生姓名。 */
    private String name;

    /** 医生头像地址。 */
    @JsonProperty("image_url")
    private String imageUrl;

    /** HIS 医生编号。 */
    @JsonProperty("his_doc_id")
    private String hisDocId;

    /** 参加工作日期。 */
    @JsonProperty("work_date")
    private String workDate;

    /** 毕业院校。 */
    private String school;

    /** 性别。 */
    private String sex;

    /** 医生工号。 */
    @JsonProperty("doc_number")
    private String docNumber;

    /** 医院编号。 */
    @JsonProperty("hospital_id")
    private String hospitalId;

    /** 职称。 */
    @JsonProperty("professional_title")
    private String professionalTitle;

    /** 擅长领域。 */
    private String speciality;

    /** 状态。 */
    private String status;

}
