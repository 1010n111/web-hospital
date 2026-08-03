package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 问卷答卷实体。
 * 记录用户对题目的具体回答，答案中可能包含用户提供的健康或就诊上下文信息，
 * 处理和排查时应避免整段日志化输出。
 */
@TableName("t_questionnaire_answer")
@Data
public class QuestionnaireAnswer implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** 提交用户ID。 */
    @TableField("user_id")
    private Integer userId;
    /** 患者ID。 */
    @TableField("patient_id")
    private Integer patientId;
    /** 问卷ID。 */
    @TableField("questionnaire_id")
    private Integer questionnaireId;
    /** 题目ID。 */
    @TableField("item_id")
    private String itemId;
    /** 题目名称。 */
    @TableField("item_name")
    private String itemName;
    /** 题目答案，可能包含敏感健康信息。 */
    @TableField("item_answer")
    private String itemAnswer;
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

    public QuestionnaireAnswer(final Integer id, final Integer userId, final Integer patientId, final Integer questionnaireId, final String itemId, final String itemName, final String itemAnswer, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.userId = userId;
        this.patientId = patientId;
        this.questionnaireId = questionnaireId;
        this.itemId = itemId;
        this.itemName = itemName;
        this.itemAnswer = itemAnswer;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public QuestionnaireAnswer() {
    }

}
