package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 问卷题目实体。
 * 描述单个题目的名称、类型、可选项及审计信息。
 */
@TableName("t_questionnaire_item")
@Data
public class QuestionnaireItem implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** 所属问卷ID。 */
    @TableField("questionnaire_id")
    private Integer questionnaireId;
    /** 题目名称。 */
    @TableField("item_name")
    private String itemName;
    /** 题目类型。 */
    @TableField("item_type")
    private String itemType;
    /** 题目选项，通常为 JSON 或分隔文本。 */
    @TableField("item_options")
    private String itemOptions;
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

    public QuestionnaireItem(final Integer id, final Integer questionnaireId, final String itemName, final String itemType, final String itemOptions, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.questionnaireId = questionnaireId;
        this.itemName = itemName;
        this.itemType = itemType;
        this.itemOptions = itemOptions;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public QuestionnaireItem() {
    }

}
