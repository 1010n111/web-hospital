package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import org.apache.batik.util.XBLConstants;
import org.springframework.web.servlet.tags.BindTag;

import java.io.Serializable;
import java.util.Date;

/**
 * 资讯内容实体，描述文章标题、分类、封面和正文内容。
 */
@TableName("t_information")
@Data
public class Information implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** 标题。 */
    @TableField("title")
    private String title;
    /** 资讯类型。 */
    @TableField("type")
    private Integer type;
    /** 封面图。 */
    @TableField("image_url")
    private String imageUrl;
    /** 正文内容。 */
    @TableField(XBLConstants.XBL_CONTENT_TAG)
    private String content;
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

    public Information(final Integer id, final String title, final Integer type, final String imageUrl, final String content, final Integer status, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.title = title;
        this.type = type;
        this.imageUrl = imageUrl;
        this.content = content;
        this.status = status;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public Information() {
    }

}
