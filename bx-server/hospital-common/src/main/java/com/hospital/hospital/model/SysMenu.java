package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.*;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;
import java.io.Serializable;
import java.util.*;

@TableName("sys_menu")
@Data
/**
 * 系统菜单实体。
 */
public class SysMenu implements Serializable {
    private static final long serialVersionUID = 1;

    @TableId(value = "menu_id", type = IdType.AUTO)
    private Long menuId;

    @NotBlank(message = "菜单名称不能为空")
    @Size(min = 0, max = 50, message = "菜单名称长度不能超过50个字符")
    private String menuName;

    /**
     * 父级菜单名称。
     */
    @TableField(exist = false)
    private String parentName;
    /**
     * 父级菜单ID。
     */
    private Long parentId;

    @NotBlank(message = "显示顺序不能为空")
    private String orderNum;

    @Size(min = 0, max = 200, message = "路由地址不能超过200个字符")
    private String path;

    @Size(min = 0, max = 200, message = "组件路径不能超过255个字符")
    private String component;
    /**
     * 是否外链。
     */
    private String isFrame;
    /**
     * 是否缓存。
     */
    private String isCache;

    @NotBlank(message = "菜单类型不能为空")
    /**
     * 菜单类型。
     */
    private String menuType;
    /**
     * 菜单显示状态。
     */
    private String visible;
    /**
     * 菜单启用状态。
     */
    private String status;

    @Size(min = 0, max = 100, message = "权限标识长度不能超过100个字符")
    /**
     * 权限标识。
     */
    private String perms;
    /**
     * 菜单图标。
     */
    private String icon;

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

    /**
     * 子菜单列表。
     */
    @TableField(exist = false)
    private List<SysMenu> children = new ArrayList();

    public SysMenu setMenuId(final Long menuId) {
        this.menuId = menuId;
        return this;
    }

    public SysMenu setMenuName(final String menuName) {
        this.menuName = menuName;
        return this;
    }

    public SysMenu setParentName(final String parentName) {
        this.parentName = parentName;
        return this;
    }

    public SysMenu setParentId(final Long parentId) {
        this.parentId = parentId;
        return this;
    }

    public SysMenu setOrderNum(final String orderNum) {
        this.orderNum = orderNum;
        return this;
    }

    public SysMenu setPath(final String path) {
        this.path = path;
        return this;
    }

    public SysMenu setComponent(final String component) {
        this.component = component;
        return this;
    }

    public SysMenu setIsFrame(final String isFrame) {
        this.isFrame = isFrame;
        return this;
    }

    public SysMenu setIsCache(final String isCache) {
        this.isCache = isCache;
        return this;
    }

    public SysMenu setMenuType(final String menuType) {
        this.menuType = menuType;
        return this;
    }

    public SysMenu setVisible(final String visible) {
        this.visible = visible;
        return this;
    }

    public SysMenu setStatus(final String status) {
        this.status = status;
        return this;
    }

    public SysMenu setPerms(final String perms) {
        this.perms = perms;
        return this;
    }

    public SysMenu setIcon(final String icon) {
        this.icon = icon;
        return this;
    }

    public SysMenu setCreateBy(final String createBy) {
        this.createBy = createBy;
        return this;
    }

    public SysMenu setCreateTime(final Date createTime) {
        this.createTime = createTime;
        return this;
    }

    public SysMenu setUpdateBy(final String updateBy) {
        this.updateBy = updateBy;
        return this;
    }

    public SysMenu setUpdateTime(final Date updateTime) {
        this.updateTime = updateTime;
        return this;
    }

    public SysMenu setRemark(final String remark) {
        this.remark = remark;
        return this;
    }

    public SysMenu setParams(final Map<String, Object> params) {
        this.params = params;
        return this;
    }

    public SysMenu setChildren(final List<SysMenu> children) {
        this.children = children;
        return this;
    }

}
