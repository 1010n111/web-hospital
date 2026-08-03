package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 排班替班记录。
 */
@TableName("t_schedule_replace")
@Data
public class ScheduleReplace implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    @TableField("schedule_id")
    /** 原排班ID。 */
    private Integer scheduleId;
    @TableField("doctor_id")
    /** 替班医生ID。 */
    private Integer doctorId;
    @TableField("doctor_name")
    /** 替班医生姓名。 */
    private String doctorName;
    @TableField("reason")
    /** 替班原因。 */
    private String reason;
    @TableField(value = "create_by", fill = FieldFill.INSERT)
    private String createBy;
    @TableField(value = "create_time", fill = FieldFill.INSERT)
    private Date createTime;
    @TableField(value = "update_by", fill = FieldFill.INSERT_UPDATE)
    private String updateBy;
    @TableField(value = "update_time", fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;

    public ScheduleReplace(final Integer id, final Integer scheduleId, final Integer doctorId, final String doctorName, final String reason, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.scheduleId = scheduleId;
        this.doctorId = doctorId;
        this.doctorName = doctorName;
        this.reason = reason;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public ScheduleReplace() {
    }

    public ScheduleReplace(Integer scheduleId, Integer doctorId, String doctorName, String reason) {
        this.scheduleId = scheduleId;
        this.doctorId = doctorId;
        this.doctorName = doctorName;
        this.reason = reason;
    }
}
