package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

@TableName("sys_role_menu")
@Data
/**
 * 角色与菜单关联实体。
 */
public class SysRoleMenu {
    /**
     * 角色ID。
     */
    private Long roleId;
    /**
     * 菜单ID。
     */
    private Long menuId;

    public SysRoleMenu setRoleId(final Long roleId) {
        this.roleId = roleId;
        return this;
    }

    public SysRoleMenu setMenuId(final Long menuId) {
        this.menuId = menuId;
        return this;
    }

}
