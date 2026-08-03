package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.*;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;
import org.apache.batik.util.XBLConstants;
import org.springframework.web.servlet.tags.BindTag;

import java.io.Serializable;
import java.util.Date;

/**
 * 医院公告实体，保存公告标题、内容与发布时效信息。
 */
@TableName("t_hospital_notice")
@Data
public class HospitalNotice implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** 公告标题。 */
    @TableField("title")
    private String title;
    /** 公告内容。 */
    @TableField(XBLConstants.XBL_CONTENT_TAG)
    private String content;
    /** 发布状态。 */
    @TableField("publish_status")
    private Integer publishStatus;
    /** 发布时间。 */
    @TableField("publish_time")
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date publishTime;
    /** 过期时间。 */
    @TableField("expire_time")
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date expireTime;
    /** 状态。 */
    @TableField(BindTag.STATUS_VARIABLE_NAME)
    private Integer status;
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

    public HospitalNotice(final Integer id, final String title, final String content, final Integer publishStatus, final Date publishTime, final Date expireTime, final Integer status, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.title = title;
        this.content = content;
        this.publishStatus = publishStatus;
        this.publishTime = publishTime;
        this.expireTime = expireTime;
        this.status = status;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public HospitalNotice() {
    }

}
