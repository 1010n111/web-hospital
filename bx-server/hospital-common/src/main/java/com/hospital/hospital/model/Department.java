package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import org.apache.xpath.compiler.Keywords;
import org.springframework.web.servlet.tags.BindTag;

import java.io.Serializable;
import java.util.Date;

/**
 * 科室信息实体，描述医院科室基础资料、层级与展示信息。
 */
@TableName("t_department")
@Data
public class Department implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** HIS 科室标识。 */
    @TableField("his_dept_id")
    private String hisDeptId;
    /** 科室名称。 */
    @TableField("dept_name")
    private String deptName;
    /** 科室类型。 */
    @TableField("dept_type")
    private Integer deptType;
    /** 科室编码。 */
    @TableField("code")
    private String code;
    /** 科室图片。 */
    @TableField("image_url")
    private String imageUrl;
    /** 联系电话。 */
    @TableField("telephone")
    private String telephone;
    /** 所在位置。 */
    @TableField(Keywords.FUNC_POSITION_STRING)
    private String position;
    /** 科室简介。 */
    @TableField("introduction")
    private String introduction;
    /** 状态。 */
    @TableField(BindTag.STATUS_VARIABLE_NAME)
    private Integer status;
    /** 是否特色科室。 */
    @TableField("special")
    private Integer special;
    /** 排序序号。 */
    @TableField("iseq")
    private Integer iseq;
    /** 上级科室。 */
    @TableField("parent_id")
    private Integer parentId;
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
    /** 排序方向，非持久化字段。 */
    @TableField(exist = false)
    private Integer orderWay;

    public Department(final Integer id, final String hisDeptId, final String deptName, final Integer deptType, final String code, final String imageUrl, final String telephone, final String position, final String introduction, final Integer status, final Integer special, final Integer iseq, final Integer parentId, final String createBy, final Date createTime, final String updateBy, final Date updateTime, final Integer orderWay) {
        this.id = id;
        this.hisDeptId = hisDeptId;
        this.deptName = deptName;
        this.deptType = deptType;
        this.code = code;
        this.imageUrl = imageUrl;
        this.telephone = telephone;
        this.position = position;
        this.introduction = introduction;
        this.status = status;
        this.special = special;
        this.iseq = iseq;
        this.parentId = parentId;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
        this.orderWay = orderWay;
    }

    public Department() {
    }

}
