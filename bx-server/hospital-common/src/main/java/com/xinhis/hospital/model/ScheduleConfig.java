package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.*;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;
import org.springframework.web.servlet.tags.BindTag;

import java.io.Serializable;
import java.util.Date;

/**
 * 排班时间段配置。
 */
@TableName("t_schedule_config")
@Data
public class ScheduleConfig implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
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
    @TableField("total_num")
    /** 总号源数。 */
    private Integer totalNum;
    @TableField("interval_min")
    /** 间隔分钟数。 */
    private Integer intervalMin;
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

    public ScheduleConfig(final Integer id, final Integer visitType, final Date beginTime, final Date endTime, final Integer totalNum, final Integer intervalMin, final Integer status, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.visitType = visitType;
        this.beginTime = beginTime;
        this.endTime = endTime;
        this.totalNum = totalNum;
        this.intervalMin = intervalMin;
        this.status = status;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public ScheduleConfig() {
    }

}
