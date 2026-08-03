package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;
import org.springframework.web.servlet.tags.BindTag;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

/**
 * 问卷定义实体。
 * 维护问卷标题、有效期、状态及审计信息，并可关联题目列表。
 */
@TableName("t_questionnaire")
@Data
public class Questionnaire implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    @TableField("title")
    private String title;
    /** 问卷开始日期。 */
    @TableField("begin_date")
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date beginDate;
    /** 问卷结束日期。 */
    @TableField("end_date")
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date endDate;
    /** 问卷状态。 */
    @TableField(BindTag.STATUS_VARIABLE_NAME)
    private Integer status;
    /** 创建人。 */
    @TableField("create_by")
    private String createBy;
    /** 创建时间。 */
    @TableField("create_time")
    private Date createTime;
    /** 更新人。 */
    @TableField("update_by")
    private String updateBy;
    /** 更新时间。 */
    @TableField("update_time")
    private Date updateTime;
    /** 问卷题目列表，仅内存组装使用。 */
    @TableField(exist = false)
    private List<QuestionnaireItem> items;

    public Questionnaire(final Integer id, final String title, final Date beginDate, final Date endDate, final Integer status, final String createBy, final Date createTime, final String updateBy, final Date updateTime, final List<QuestionnaireItem> items) {
        this.items = null;
        this.id = id;
        this.title = title;
        this.beginDate = beginDate;
        this.endDate = endDate;
        this.status = status;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
        this.items = items;
    }

    public Questionnaire() {
        this.items = null;
    }

}
