package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.*;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.xinhis.hospital.annotation.Excel;
import com.xinhis.hospital.annotation.Excels;
import lombok.Data;

import javax.validation.constraints.Email;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;
import java.io.Serializable;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 系统后台用户实体。
 *
 * <p>账号、邮箱、手机号、密码、登录 IP 等均属于敏感信息，禁止直接打印完整对象到日志。</p>
 */
@TableName("sys_user")
@Data
public class SysUser implements Serializable {
    private static final long serialVersionUID = 1;

    /** 用户序号。 */
    @Excel(name = "用户序号", cellType = Excel.ColumnType.NUMERIC, prompt = "用户编号")
    @TableId(value = "user_id", type = IdType.AUTO)
    private Long userId;

    /** 部门ID。 */
    @Excel(name = "部门编号", type = Excel.Type.IMPORT)
    private Long deptId;

    /** 登录账号，敏感信息。 */
    @NotBlank(message = "用户账号不能为空")
    @Size(min = 0, max = 30, message = "用户账号长度不能超过30个字符")
    @Excel(name = "登录名称")
    private String userName;

    /** 用户昵称。 */
    @Size(min = 0, max = 30, message = "用户昵称长度不能超过30个字符")
    @Excel(name = "用户名称")
    private String nickName;

    /** 邮箱，敏感信息。 */
    @Email(message = "邮箱格式不正确")
    @Size(min = 0, max = 50, message = "邮箱长度不能超过50个字符")
    @Excel(name = "用户邮箱")
    private String email;

    /** 手机号，敏感信息。 */
    @Size(min = 0, max = 11, message = "手机号码长度不能超过11个字符")
    @Excel(name = "手机号码")
    private String phonenumber;

    /** 性别。 */
    @Excel(name = "用户性别", readConverterExp = "0=男,1=女,2=未知")
    private String sex;
    /** 头像地址。 */
    private String avatar;
    /** 密码，敏感信息，禁止明文日志输出。 */
    private String password;

    /** 账号状态。 */
    @Excel(name = "帐号状态", readConverterExp = "0=正常,1=停用")
    private String status;

    /** 删除标记。 */
    @TableLogic
    private String delFlag;

    /** 最后登录 IP，敏感信息。 */
    @Excel(name = "最后登录IP", type = Excel.Type.EXPORT)
    private String loginIp;

    /** 最后登录时间。 */
    @Excel(name = "最后登录时间", width = 30.0d, dateFormat = "yyyy-MM-dd HH:mm:ss", type = Excel.Type.EXPORT)
    private Date loginDate;

    /** 创建人。 */
    @TableField(fill = FieldFill.INSERT)
    private String createBy;

    /** 创建时间。 */
    @TableField(fill = FieldFill.INSERT)
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;

    /** 更新人。 */
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private String updateBy;

    /** 更新时间。 */
    @TableField(fill = FieldFill.INSERT_UPDATE)
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date updateTime;
    /** 备注。 */
    private String remark;

    /** 查询参数。 */
    @TableField(exist = false)
    private Map<String, Object> params = new HashMap();

    /** 部门信息。 */
    @TableField(exist = false)
    @Excels({@Excel(name = "部门名称", targetAttr = "deptName", type = Excel.Type.EXPORT), @Excel(name = "部门负责人", targetAttr = "leader", type = Excel.Type.EXPORT)})
    private SysDept dept;

    /** 角色列表。 */
    @TableField(exist = false)
    private List<SysRole> roles;

    /** 角色ID集合。 */
    @TableField(exist = false)
    private Long[] roleIds;

    /** 岗位ID集合。 */
    @TableField(exist = false)
    private Long[] postIds;

    public SysUser() {
    }

    public SysUser(Long userId) {
        this.userId = userId;
    }

    public static boolean isAdmin(Long userId) {
        return userId != null && 1 == userId.longValue();
    }

    public SysUser setUserId(final Long userId) {
        this.userId = userId;
        return this;
    }

    public SysUser setDeptId(final Long deptId) {
        this.deptId = deptId;
        return this;
    }

    public SysUser setUserName(final String userName) {
        this.userName = userName;
        return this;
    }

    public SysUser setNickName(final String nickName) {
        this.nickName = nickName;
        return this;
    }

    public SysUser setEmail(final String email) {
        this.email = email;
        return this;
    }

    public SysUser setPhonenumber(final String phonenumber) {
        this.phonenumber = phonenumber;
        return this;
    }

    public SysUser setSex(final String sex) {
        this.sex = sex;
        return this;
    }

    public SysUser setAvatar(final String avatar) {
        this.avatar = avatar;
        return this;
    }

    public SysUser setStatus(final String status) {
        this.status = status;
        return this;
    }

    public SysUser setDelFlag(final String delFlag) {
        this.delFlag = delFlag;
        return this;
    }

    public SysUser setLoginIp(final String loginIp) {
        this.loginIp = loginIp;
        return this;
    }

    public SysUser setLoginDate(final Date loginDate) {
        this.loginDate = loginDate;
        return this;
    }

    public SysUser setCreateBy(final String createBy) {
        this.createBy = createBy;
        return this;
    }

    public SysUser setCreateTime(final Date createTime) {
        this.createTime = createTime;
        return this;
    }

    public SysUser setUpdateBy(final String updateBy) {
        this.updateBy = updateBy;
        return this;
    }

    public SysUser setUpdateTime(final Date updateTime) {
        this.updateTime = updateTime;
        return this;
    }

    public SysUser setRemark(final String remark) {
        this.remark = remark;
        return this;
    }

    public SysUser setParams(final Map<String, Object> params) {
        this.params = params;
        return this;
    }

    public SysUser setDept(final SysDept dept) {
        this.dept = dept;
        return this;
    }

    public SysUser setRoles(final List<SysRole> roles) {
        this.roles = roles;
        return this;
    }

    public SysUser setRoleIds(final Long[] roleIds) {
        this.roleIds = roleIds;
        return this;
    }

    public SysUser setPostIds(final Long[] postIds) {
        this.postIds = postIds;
        return this;
    }

    @JsonIgnore
    @JsonProperty
    public String getPassword() {
        return this.password;
    }

    public SysUser setPassword(final String password) {
        this.password = password;
        return this;
    }

    public boolean isAdmin() {
        return isAdmin(this.userId);
    }
}
