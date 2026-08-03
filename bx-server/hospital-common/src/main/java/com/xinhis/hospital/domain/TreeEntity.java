package com.xinhis.hospital.domain;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

/**
 * 树形基础实体，补充父节点、排序和层级路径信息。
 */
public class TreeEntity extends BaseEntity {
    private static final long serialVersionUID = 1;
    /**
     * 父节点名称。
     */
    private String parentName;
    /**
     * 父节点ID。
     */
    private Long parentId;
    /**
     * 排序号。
     */
    private Integer orderNum;
    /**
     * 祖级路径。
     */
    private String ancestors;
    /**
     * 子节点。
     */
    private List<?> children = new ArrayList();

    @Override // com.xinhis.hospital.domain.BaseEntity
    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof TreeEntity)) {
            return false;
        }
        TreeEntity other = (TreeEntity) o;
        if (!other.canEqual(this) || !super.equals(o)) {
            return false;
        }
        Object this$parentName = getParentName();
        Object other$parentName = other.getParentName();
        if (this$parentName == null) {
            if (other$parentName != null) {
                return false;
            }
        } else if (!this$parentName.equals(other$parentName)) {
            return false;
        }
        Object this$parentId = getParentId();
        Object other$parentId = other.getParentId();
        if (this$parentId == null) {
            if (other$parentId != null) {
                return false;
            }
        } else if (!this$parentId.equals(other$parentId)) {
            return false;
        }
        Object this$orderNum = getOrderNum();
        Object other$orderNum = other.getOrderNum();
        if (this$orderNum == null) {
            if (other$orderNum != null) {
                return false;
            }
        } else if (!this$orderNum.equals(other$orderNum)) {
            return false;
        }
        Object this$ancestors = getAncestors();
        Object other$ancestors = other.getAncestors();
        if (this$ancestors == null) {
            if (other$ancestors != null) {
                return false;
            }
        } else if (!this$ancestors.equals(other$ancestors)) {
            return false;
        }
        Object this$children = getChildren();
        Object other$children = other.getChildren();
        return Objects.equals(this$children, other$children);
    }

    @Override // com.xinhis.hospital.domain.BaseEntity
    protected boolean canEqual(final Object other) {
        return other instanceof TreeEntity;
    }

    @Override // com.xinhis.hospital.domain.BaseEntity
    public int hashCode() {
        int result = super.hashCode();
        Object $parentName = getParentName();
        int result2 = (result * 59) + ($parentName == null ? 43 : $parentName.hashCode());
        Object $parentId = getParentId();
        int result3 = (result2 * 59) + ($parentId == null ? 43 : $parentId.hashCode());
        Object $orderNum = getOrderNum();
        int result4 = (result3 * 59) + ($orderNum == null ? 43 : $orderNum.hashCode());
        Object $ancestors = getAncestors();
        int result5 = (result4 * 59) + ($ancestors == null ? 43 : $ancestors.hashCode());
        Object $children = getChildren();
        return (result5 * 59) + ($children == null ? 43 : $children.hashCode());
    }

    @Override // com.xinhis.hospital.domain.BaseEntity
    public String toString() {
        return "TreeEntity(parentName=" + getParentName() + ", parentId=" + getParentId() + ", orderNum=" + getOrderNum() + ", ancestors=" + getAncestors() + ", children=" + getChildren() + ")";
    }

    public String getParentName() {
        return this.parentName;
    }

    public TreeEntity setParentName(final String parentName) {
        this.parentName = parentName;
        return this;
    }

    public Long getParentId() {
        return this.parentId;
    }

    public TreeEntity setParentId(final Long parentId) {
        this.parentId = parentId;
        return this;
    }

    public Integer getOrderNum() {
        return this.orderNum;
    }

    public TreeEntity setOrderNum(final Integer orderNum) {
        this.orderNum = orderNum;
        return this;
    }

    public String getAncestors() {
        return this.ancestors;
    }

    public TreeEntity setAncestors(final String ancestors) {
        this.ancestors = ancestors;
        return this;
    }

    public List<?> getChildren() {
        return this.children;
    }

    public TreeEntity setChildren(final List<?> children) {
        this.children = children;
        return this;
    }
}
