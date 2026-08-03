package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import org.apache.batik.util.XBLConstants;
import org.springframework.web.servlet.tags.BindTag;

import java.io.Serializable;
import java.util.Date;

@TableName("t_message")
@Data
/**
 * 消息实体。
 * <p>用于站内消息和通知，消息内容可能包含业务敏感信息，日志中不要完整输出 content、患者和订单相关字段值。</p>
 */
public class Message implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    @TableField("user_id")
    private Integer userId;
    @TableField("type")
    private Integer type;
    @TableField("title")
    private String title;
    /** 消息内容，可能包含敏感业务信息，日志中应避免直接打印全文。 */
    @TableField(XBLConstants.XBL_CONTENT_TAG)
    private String content;
    @TableField("time")
    private Date time;
    @TableField(BindTag.STATUS_VARIABLE_NAME)
    private Integer status;
    @TableField("create_by")
    private String createBy;
    @TableField("create_time")
    private Date createTime;
    @TableField("update_by")
    private String updateBy;
    @TableField("update_time")
    private Date updateTime;

    public Message(final Integer id, final Integer userId, final Integer type, final String title, final String content, final Date time, final Integer status, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.userId = userId;
        this.type = type;
        this.title = title;
        this.content = content;
        this.time = time;
        this.status = status;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public Message() {
    }

}
