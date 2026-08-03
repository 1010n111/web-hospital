package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.*;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;
import org.springframework.web.servlet.tags.BindTag;

import java.io.Serializable;
import java.util.Date;

/**
 * 医生信息实体，对应医院医生基础资料与排班展示数据。
 */
@TableName("t_doctor")
@Data
public class Doctor implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** HIS 科室标识。 */
    @TableField("his_dept_id")
    private String hisDeptId;
    /** HIS 医生标识。 */
    @TableField("his_doctor_id")
    private String hisDoctorId;
    /** 关联的科室主键。 */
    @TableField(exist = false)
    private Integer departmentId;
    /** 科室名称。 */
    @TableField(exist = false)
    private String deptName;
    /** 医生编号。 */
    @TableField("doctor_number")
    private String doctorNumber;
    /** 医生姓名。 */
    @TableField("doctor_name")
    private String doctorName;
    /** 性别。 */
    @TableField("sex")
    private Integer sex;
    /** 出生日期。 */
    @TableField("birthday")
    private String birthday;
    /** 职称。 */
    @TableField("professional_title")
    private String professionalTitle;
    /** 参加工作日期。 */
    @TableField("work_date")
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date workDate;
    /** 擅长领域。 */
    @TableField("speciality")
    private String speciality;
    /** 头像地址。 */
    @TableField("image_url")
    private String imageUrl;
    /** 学校或毕业院校。 */
    @TableField("school")
    private String school;
    /** 个人简介。 */
    @TableField("introduction")
    private String introduction;
    /** 状态。 */
    @TableField(BindTag.STATUS_VARIABLE_NAME)
    private Integer status;
    /** 是否专病/特色医生。 */
    @TableField("special")
    private Integer special;
    /** 前端选择页是否展示。 */
    @TableField("select_display")
    private Integer selectDisplay;
    /** 排序序号。 */
    @TableField("iseq")
    private Integer iseq;
    /** 创建人。 */
    @TableField(value = "create_by", fill = FieldFill.INSERT)
    private String createBy;
    /** 创建时间。 */
    @TableField(value = "create_time", fill = FieldFill.INSERT)
    private Date createTime;
    /** 更新人。 */
    @TableField(value = "update_by", fill = FieldFill.INSERT_UPDATE)
    private String updateBy;
    /** 更新时间。 */
    @TableField(value = "update_time", fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;
    /** 剩余号源数。 */
    @TableField(exist = false)
    private Integer remainNum;
    /** 排班开始时间。 */
    @TableField(exist = false)
    private String scheduleBeginTime;
    /** 排班结束时间。 */
    @TableField(exist = false)
    private String scheduleEndTime;
    /** 排班明细主键。 */
    @TableField(exist = false)
    private Integer scheduleDetailId;

    public Doctor(final Integer id, final String hisDeptId, final String hisDoctorId, final Integer departmentId, final String deptName, final String doctorNumber, final String doctorName, final Integer sex, final String birthday, final String professionalTitle, final Date workDate, final String speciality, final String imageUrl, final String school, final String introduction, final Integer status, final Integer special, final Integer selectDisplay, final Integer iseq, final String createBy, final Date createTime, final String updateBy, final Date updateTime, final Integer remainNum, final String scheduleBeginTime, final String scheduleEndTime, final Integer scheduleDetailId) {
        this.id = id;
        this.hisDeptId = hisDeptId;
        this.hisDoctorId = hisDoctorId;
        this.departmentId = departmentId;
        this.deptName = deptName;
        this.doctorNumber = doctorNumber;
        this.doctorName = doctorName;
        this.sex = sex;
        this.birthday = birthday;
        this.professionalTitle = professionalTitle;
        this.workDate = workDate;
        this.speciality = speciality;
        this.imageUrl = imageUrl;
        this.school = school;
        this.introduction = introduction;
        this.status = status;
        this.special = special;
        this.selectDisplay = selectDisplay;
        this.iseq = iseq;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
        this.remainNum = remainNum;
        this.scheduleBeginTime = scheduleBeginTime;
        this.scheduleEndTime = scheduleEndTime;
        this.scheduleDetailId = scheduleDetailId;
    }

    public Doctor() {
    }

}
