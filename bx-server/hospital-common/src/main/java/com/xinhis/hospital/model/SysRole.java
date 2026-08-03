package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.*;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.xinhis.hospital.annotation.Excel;
import lombok.Data;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;
import java.io.Serializable;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

@TableName("sys_role")
@Data
/**
 * 系统角色实体。
 */
public class SysRole implements Serializable {
    private static final long serialVersionUID = 1;

    @Excel(name = "角色序号", cellType = Excel.ColumnType.NUMERIC)
    @TableId(value = "role_id", type = IdType.AUTO)
    private Long roleId;

    @NotBlank(message = "角色名称不能为空")
    @Excel(name = "角色名称")
    @Size(min = 0, max = 30, message = "角色名称长度不能超过30个字符")
    private String roleName;

    @NotBlank(message = "权限字符不能为空")
    @Excel(name = "角色权限")
    @Size(min = 0, max = 100, message = "权限字符长度不能超过100个字符")
    private String roleKey;

    @NotBlank(message = "显示顺序不能为空")
    @Excel(name = "角色排序")
    private String roleSort;

    /**
     * 数据权限范围。
     */
    @Excel(name = "数据范围", readConverterExp = "1=所有数据权限,2=自定义数据权限,3=本部门数据权限,4=本部门及以下数据权限")
    private String dataScope;
    /**
     * 菜单树选择是否严格匹配。
     */
    private boolean menuCheckStrictly;
    /**
     * 部门树选择是否严格匹配。
     */
    private boolean deptCheckStrictly;

    @Excel(name = "角色状态", readConverterExp = "0=正常,1=停用")
    private String status;

    @TableLogic
    private String delFlag;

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
    private String remark;

    @TableField(exist = false)
    private Map<String, Object> params = new HashMap();

    @TableField(exist = false)
    private boolean flag = false;

    /**
     * 角色关联的菜单ID集合。
     */
    @TableField(exist = false)
    private Long[] menuIds;

    /**
     * 角色关联的部门ID集合。
     */
    @TableField(exist = false)
    private Long[] deptIds;

    public SysRole() {
    }

    public SysRole(Long roleId) {
        this.roleId = roleId;
    }

    public static boolean isAdmin(Long roleId) {
        return roleId != null && 1 == roleId.longValue();
    }

    public SysRole setRoleId(final Long roleId) {
        this.roleId = roleId;
        return this;
    }

    public SysRole setRoleName(final String roleName) {
        this.roleName = roleName;
        return this;
    }

    public SysRole setRoleKey(final String roleKey) {
        this.roleKey = roleKey;
        return this;
    }

    public SysRole setRoleSort(final String roleSort) {
        this.roleSort = roleSort;
        return this;
    }

    public SysRole setDataScope(final String dataScope) {
        this.dataScope = dataScope;
        return this;
    }

    public SysRole setMenuCheckStrictly(final boolean menuCheckStrictly) {
        this.menuCheckStrictly = menuCheckStrictly;
        return this;
    }

    public SysRole setDeptCheckStrictly(final boolean deptCheckStrictly) {
        this.deptCheckStrictly = deptCheckStrictly;
        return this;
    }

    public SysRole setStatus(final String status) {
        this.status = status;
        return this;
    }

    public SysRole setDelFlag(final String delFlag) {
        this.delFlag = delFlag;
        return this;
    }

    public SysRole setCreateBy(final String createBy) {
        this.createBy = createBy;
        return this;
    }

    public SysRole setCreateTime(final Date createTime) {
        this.createTime = createTime;
        return this;
    }

    public SysRole setUpdateBy(final String updateBy) {
        this.updateBy = updateBy;
        return this;
    }

    public SysRole setUpdateTime(final Date updateTime) {
        this.updateTime = updateTime;
        return this;
    }

    public SysRole setRemark(final String remark) {
        this.remark = remark;
        return this;
    }

    public SysRole setParams(final Map<String, Object> params) {
        this.params = params;
        return this;
    }

    public SysRole setFlag(final boolean flag) {
        this.flag = flag;
        return this;
    }

    public SysRole setMenuIds(final Long[] menuIds) {
        this.menuIds = menuIds;
        return this;
    }

    public SysRole setDeptIds(final Long[] deptIds) {
        this.deptIds = deptIds;
        return this;
    }

    public boolean isAdmin() {
        return isAdmin(this.roleId);
    }
}
