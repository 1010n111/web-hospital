package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@TableName("sys_user_role")
@Data
/**
 * 用户与角色关联实体。
 */
public class SysUserRole {
    /**
     * 用户ID。
     */
    private Long userId;
    /**
     * 角色ID。
     */
    private Long roleId;

    public SysUserRole setUserId(final Long userId) {
        this.userId = userId;
        return this;
    }

    public SysUserRole setRoleId(final Long roleId) {
        this.roleId = roleId;
        return this;
    }

}
