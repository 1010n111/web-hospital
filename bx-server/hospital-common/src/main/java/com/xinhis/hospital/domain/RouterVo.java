package com.xinhis.hospital.domain;

import java.io.Serializable;
import java.util.List;
import java.util.Objects;

/**
 * 前端路由返回对象，用于组装菜单和子路由。
 */
public class RouterVo implements Serializable {
    /**
     * 路由名称。
     */
    private String name;
    /**
     * 路由路径。
     */
    private String path;
    /**
     * 是否隐藏。
     */
    private boolean hidden;
    /**
     * 重定向地址。
     */
    private String redirect;
    /**
     * 组件路径。
     */
    private String component;
    /**
     * 是否始终显示。
     */
    private Boolean alwaysShow;
    /**
     * 路由元信息。
     */
    private MetaVo meta;
    /**
     * 子路由。
     */
    private List<RouterVo> children;

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof RouterVo)) {
            return false;
        }
        RouterVo other = (RouterVo) o;
        if (!other.canEqual(this)) {
            return false;
        }
        Object this$name = getName();
        Object other$name = other.getName();
        if (this$name == null) {
            if (other$name != null) {
                return false;
            }
        } else if (!this$name.equals(other$name)) {
            return false;
        }
        Object this$path = getPath();
        Object other$path = other.getPath();
        if (this$path == null) {
            if (other$path != null) {
                return false;
            }
        } else if (!this$path.equals(other$path)) {
            return false;
        }
        if (isHidden() != other.isHidden()) {
            return false;
        }
        Object this$redirect = getRedirect();
        Object other$redirect = other.getRedirect();
        if (this$redirect == null) {
            if (other$redirect != null) {
                return false;
            }
        } else if (!this$redirect.equals(other$redirect)) {
            return false;
        }
        Object this$component = getComponent();
        Object other$component = other.getComponent();
        if (this$component == null) {
            if (other$component != null) {
                return false;
            }
        } else if (!this$component.equals(other$component)) {
            return false;
        }
        Object this$alwaysShow = getAlwaysShow();
        Object other$alwaysShow = other.getAlwaysShow();
        if (this$alwaysShow == null) {
            if (other$alwaysShow != null) {
                return false;
            }
        } else if (!this$alwaysShow.equals(other$alwaysShow)) {
            return false;
        }
        Object this$meta = getMeta();
        Object other$meta = other.getMeta();
        if (this$meta == null) {
            if (other$meta != null) {
                return false;
            }
        } else if (!this$meta.equals(other$meta)) {
            return false;
        }
        Object this$children = getChildren();
        Object other$children = other.getChildren();
        return Objects.equals(this$children, other$children);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof RouterVo;
    }

    public int hashCode() {
        Object $name = getName();
        int result = (59) + ($name == null ? 43 : $name.hashCode());
        Object $path = getPath();
        int result2 = (((result * 59) + ($path == null ? 43 : $path.hashCode())) * 59) + (isHidden() ? 79 : 97);
        Object $redirect = getRedirect();
        int result3 = (result2 * 59) + ($redirect == null ? 43 : $redirect.hashCode());
        Object $component = getComponent();
        int result4 = (result3 * 59) + ($component == null ? 43 : $component.hashCode());
        Object $alwaysShow = getAlwaysShow();
        int result5 = (result4 * 59) + ($alwaysShow == null ? 43 : $alwaysShow.hashCode());
        Object $meta = getMeta();
        int result6 = (result5 * 59) + ($meta == null ? 43 : $meta.hashCode());
        Object $children = getChildren();
        return (result6 * 59) + ($children == null ? 43 : $children.hashCode());
    }

    public String toString() {
        return "RouterVo(name=" + getName() + ", path=" + getPath() + ", hidden=" + isHidden() + ", redirect=" + getRedirect() + ", component=" + getComponent() + ", alwaysShow=" + getAlwaysShow() + ", meta=" + getMeta() + ", children=" + getChildren() + ")";
    }

    public String getName() {
        return this.name;
    }

    public void setName(final String name) {
        this.name = name;
    }

    public String getPath() {
        return this.path;
    }

    public void setPath(final String path) {
        this.path = path;
    }

    public boolean isHidden() {
        return this.hidden;
    }

    public void setHidden(final boolean hidden) {
        this.hidden = hidden;
    }

    public String getRedirect() {
        return this.redirect;
    }

    public void setRedirect(final String redirect) {
        this.redirect = redirect;
    }

    public String getComponent() {
        return this.component;
    }

    public void setComponent(final String component) {
        this.component = component;
    }

    public Boolean getAlwaysShow() {
        return this.alwaysShow;
    }

    public void setAlwaysShow(final Boolean alwaysShow) {
        this.alwaysShow = alwaysShow;
    }

    public MetaVo getMeta() {
        return this.meta;
    }

    public void setMeta(final MetaVo meta) {
        this.meta = meta;
    }

    public List<RouterVo> getChildren() {
        return this.children;
    }

    public void setChildren(final List<RouterVo> children) {
        this.children = children;
    }
}
