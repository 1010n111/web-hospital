package com.hospital.server.domain;

import com.fasterxml.jackson.annotation.JsonInclude;
import com.hospital.server.model.SysDept;
import com.hospital.server.model.SysMenu;

import java.io.Serializable;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

/**
 * 树选择节点，供前端树组件直接渲染。
 */
public class TreeSelect implements Serializable {
    private static final long serialVersionUID = 1;
    /**
     * 节点ID。
     */
    private Long id;
    /**
     * 节点标签。
     */
    private String label;

    /**
     * 子节点。
     */
    @JsonInclude(JsonInclude.Include.NON_EMPTY)
    private List<TreeSelect> children;

    /**
     * 默认构造。
     */
    public TreeSelect() {
    }

    /**
     * 由部门构建树节点。
     */
    public TreeSelect(SysDept dept) {
        this.id = dept.getDeptId();
        this.label = dept.getDeptName();
        this.children = dept.getChildren().stream().map(TreeSelect::new).collect(Collectors.toList());
    }

    /**
     * 由菜单构建树节点。
     */
    public TreeSelect(SysMenu menu) {
        this.id = menu.getMenuId();
        this.label = menu.getMenuName();
        this.children = menu.getChildren().stream().map(TreeSelect::new).collect(Collectors.toList());
    }

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof TreeSelect)) {
            return false;
        }
        TreeSelect other = (TreeSelect) o;
        if (!other.canEqual(this)) {
            return false;
        }
        Object this$id = getId();
        Object other$id = other.getId();
        if (this$id == null) {
            if (other$id != null) {
                return false;
            }
        } else if (!this$id.equals(other$id)) {
            return false;
        }
        Object this$label = getLabel();
        Object other$label = other.getLabel();
        if (this$label == null) {
            if (other$label != null) {
                return false;
            }
        } else if (!this$label.equals(other$label)) {
            return false;
        }
        Object this$children = getChildren();
        Object other$children = other.getChildren();
        return Objects.equals(this$children, other$children);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof TreeSelect;
    }

    public int hashCode() {
        Object $id = getId();
        int result = (59) + ($id == null ? 43 : $id.hashCode());
        Object $label = getLabel();
        int result2 = (result * 59) + ($label == null ? 43 : $label.hashCode());
        Object $children = getChildren();
        return (result2 * 59) + ($children == null ? 43 : $children.hashCode());
    }

    public String toString() {
        return "TreeSelect(id=" + getId() + ", label=" + getLabel() + ", children=" + getChildren() + ")";
    }

    public Long getId() {
        return this.id;
    }

    public TreeSelect setId(final Long id) {
        this.id = id;
        return this;
    }

    public String getLabel() {
        return this.label;
    }

    public TreeSelect setLabel(final String label) {
        this.label = label;
        return this;
    }

    public List<TreeSelect> getChildren() {
        return this.children;
    }

    public TreeSelect setChildren(final List<TreeSelect> children) {
        this.children = children;
        return this;
    }
}
