package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 排班停诊记录。
 */
@TableName("t_schedule_stop")
@Data
public class ScheduleStop implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    @TableField("schedule_id")
    /** 排班ID。 */
    private Integer scheduleId;
    @TableField("reason")
    /** 停诊原因。 */
    private String reason;
    @TableField(value = "create_by", fill = FieldFill.INSERT)
    private String createBy;
    @TableField(value = "create_time", fill = FieldFill.INSERT)
    private Date createTime;
    @TableField(value = "update_by", fill = FieldFill.INSERT_UPDATE)
    private String updateBy;
    @TableField(value = "update_time", fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;

    public ScheduleStop(final Integer id, final Integer scheduleId, final String reason, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.scheduleId = scheduleId;
        this.reason = reason;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public ScheduleStop() {
    }

    public ScheduleStop(Integer scheduleId, String reason) {
        this.scheduleId = scheduleId;
        this.reason = reason;
    }
}
