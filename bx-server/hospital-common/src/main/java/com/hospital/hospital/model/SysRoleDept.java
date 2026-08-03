package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@TableName("sys_role_dept")
@Data
/**
 * 角色与部门关联实体。
 */
public class SysRoleDept {
    /**
     * 角色ID。
     */
    private Long roleId;
    /**
     * 部门ID。
     */
    private Long deptId;

    public SysRoleDept setRoleId(final Long roleId) {
        this.roleId = roleId;
        return this;
    }

    public SysRoleDept setDeptId(final Long deptId) {
        this.deptId = deptId;
        return this;
    }

}
