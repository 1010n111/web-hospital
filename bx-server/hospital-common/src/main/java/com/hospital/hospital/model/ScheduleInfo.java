package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.*;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;
import org.springframework.web.servlet.tags.BindTag;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

/**
 * 排班主表信息。
 */
@TableName("t_schedule_info")
@Data
public class ScheduleInfo implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    @TableField("dept_name")
    /** 科室名称。 */
    private String deptName;
    @TableField("dept_id")
    /** 科室ID。 */
    private Integer deptId;
    @TableField("doctor_name")
    /** 医生姓名。 */
    private String doctorName;
    @TableField("doctor_id")
    /** 医生ID。 */
    private Integer doctorId;
    @TableField("reg_type")
    /** 挂号类别。 */
    private Integer regType;
    @TableField("reg_type_id")
    /** HIS挂号类别编码。 */
    private String regTypeId;
    @TableField("reg_type_name")
    /** 挂号类别名称。 */
    private String regTypeName;
    @TableField("visit_date")
    /** 就诊日期。 */
    private Date visitDate;
    @TableField("visit_type")
    /** 就诊类型。 */
    private Integer visitType;
    @TableField("begin_time")
    @JsonFormat(pattern = "HH:mm")
    /** 开始时间。 */
    private Date beginTime;
    @TableField("end_time")
    @JsonFormat(pattern = "HH:mm")
    /** 结束时间。 */
    private Date endTime;
    @TableField("special")
    /** 是否特需。 */
    private Integer special;
    @TableField("reg_fee")
    /** 挂号费。 */
    private BigDecimal regFee;
    @TableField("check_fee")
    /** 检查费。 */
    private BigDecimal checkFee;
    @TableField("total_num")
    /** 总号源数。 */
    private Integer totalNum;
    @TableField("remain_num")
    /** 剩余号源数。 */
    private Integer remainNum;
    @TableField("interval_min")
    /** 间隔分钟数。 */
    private Integer intervalMin;
    @TableField("source")
    /** 数据来源。 */
    private Integer source;
    @TableField(BindTag.STATUS_VARIABLE_NAME)
    /** 状态。 */
    private Integer status;
    @TableField(value = "create_by", fill = FieldFill.INSERT)
    private String createBy;
    @TableField(value = "create_time", fill = FieldFill.INSERT)
    private Date createTime;
    @TableField(value = "update_by", fill = FieldFill.INSERT_UPDATE)
    private String updateBy;
    @TableField(value = "update_time", fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;

    public ScheduleInfo(final Integer id, final String deptName, final Integer deptId, final String doctorName, final Integer doctorId, final Integer regType, final String regTypeId, final String regTypeName, final Date visitDate, final Integer visitType, final Date beginTime, final Date endTime, final Integer special, final BigDecimal regFee, final BigDecimal checkFee, final Integer totalNum, final Integer remainNum, final Integer intervalMin, final Integer source, final Integer status, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.deptName = deptName;
        this.deptId = deptId;
        this.doctorName = doctorName;
        this.doctorId = doctorId;
        this.regType = regType;
        this.regTypeId = regTypeId;
        this.regTypeName = regTypeName;
        this.visitDate = visitDate;
        this.visitType = visitType;
        this.beginTime = beginTime;
        this.endTime = endTime;
        this.special = special;
        this.regFee = regFee;
        this.checkFee = checkFee;
        this.totalNum = totalNum;
        this.remainNum = remainNum;
        this.intervalMin = intervalMin;
        this.source = source;
        this.status = status;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public ScheduleInfo() {
    }

}
