package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.*;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;

import javax.validation.constraints.Email;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;
import java.io.Serializable;
import java.util.*;

@TableName("sys_dept")
@Data
/**
 * 部门实体。
 */
public class SysDept implements Serializable {
    private static final long serialVersionUID = 1;

    @TableId(value = "dept_id", type = IdType.AUTO)
    /**
     * 部门ID。
     */
    private Long deptId;
    /**
     * 父部门ID。
     */
    private Long parentId;
    /**
     * 祖级部门ID串。
     */
    private String ancestors;

    @NotBlank(message = "部门名称不能为空")
    @Size(min = 0, max = 30, message = "部门名称长度不能超过30个字符")
    /**
     * 部门名称。
     */
    private String deptName;

    @NotBlank(message = "显示顺序不能为空")
    /**
     * 显示顺序。
     */
    private String orderNum;
    /**
     * 负责人。
     */
    private String leader;

    @Size(min = 0, max = 11, message = "联系电话长度不能超过11个字符")
    /**
     * 联系电话。
     */
    private String phone;

    @Email(message = "邮箱格式不正确")
    @Size(min = 0, max = 50, message = "邮箱长度不能超过50个字符")
    /**
     * 邮箱。
     */
    private String email;
    /**
     * 状态。
     */
    private String status;

    @TableLogic
    private String delFlag;

    @TableField(exist = false)
    /**
     * 父部门名称。
     */
    private String parentName;

    @TableField(fill = FieldFill.INSERT)
    private String createBy;

    @TableField(fill = FieldFill.INSERT)
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private String updateBy;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date updateTime;

    @TableField(exist = false)
    /**
     * 子部门列表。
     */
    private List<SysDept> children = new ArrayList();

    @TableField(exist = false)
    private Map<String, Object> params = new HashMap();

    public SysDept setDeptId(final Long deptId) {
        this.deptId = deptId;
        return this;
    }

    public SysDept setParentId(final Long parentId) {
        this.parentId = parentId;
        return this;
    }

    public SysDept setAncestors(final String ancestors) {
        this.ancestors = ancestors;
        return this;
    }

    public SysDept setDeptName(final String deptName) {
        this.deptName = deptName;
        return this;
    }

    public SysDept setOrderNum(final String orderNum) {
        this.orderNum = orderNum;
        return this;
    }

    public SysDept setLeader(final String leader) {
        this.leader = leader;
        return this;
    }

    public SysDept setPhone(final String phone) {
        this.phone = phone;
        return this;
    }

    public SysDept setEmail(final String email) {
        this.email = email;
        return this;
    }

    public SysDept setStatus(final String status) {
        this.status = status;
        return this;
    }

    public SysDept setDelFlag(final String delFlag) {
        this.delFlag = delFlag;
        return this;
    }

    public SysDept setParentName(final String parentName) {
        this.parentName = parentName;
        return this;
    }

    public SysDept setCreateBy(final String createBy) {
        this.createBy = createBy;
        return this;
    }

    public SysDept setCreateTime(final Date createTime) {
        this.createTime = createTime;
        return this;
    }

    public SysDept setUpdateBy(final String updateBy) {
        this.updateBy = updateBy;
        return this;
    }

    public SysDept setUpdateTime(final Date updateTime) {
        this.updateTime = updateTime;
        return this;
    }

    public SysDept setChildren(final List<SysDept> children) {
        this.children = children;
        return this;
    }

    public SysDept setParams(final Map<String, Object> params) {
        this.params = params;
        return this;
    }

}
