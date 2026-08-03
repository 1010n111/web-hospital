package com.hospital.server.domain;

import java.io.Serializable;

/**
 * 路由元信息，描述菜单标题、图标和缓存控制。
 */
public class MetaVo implements Serializable {
    /**
     * 标题。
     */
    private String title;
    /**
     * 图标。
     */
    private String icon;
    /**
     * 是否不缓存。
     */
    private boolean noCache;

    /**
     * 构造基础路由元信息。
     */
    public MetaVo(String title, String icon) {
        this.title = title;
        this.icon = icon;
    }

    /**
     * 构造带缓存控制的路由元信息。
     */
    public MetaVo(String title, String icon, boolean noCache) {
        this.title = title;
        this.icon = icon;
        this.noCache = noCache;
    }

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof MetaVo)) {
            return false;
        }
        MetaVo other = (MetaVo) o;
        if (!other.canEqual(this)) {
            return false;
        }
        Object this$title = getTitle();
        Object other$title = other.getTitle();
        if (this$title == null) {
            if (other$title != null) {
                return false;
            }
        } else if (!this$title.equals(other$title)) {
            return false;
        }
        Object this$icon = getIcon();
        Object other$icon = other.getIcon();
        if (this$icon == null) {
            if (other$icon != null) {
                return false;
            }
        } else if (!this$icon.equals(other$icon)) {
            return false;
        }
        return isNoCache() == other.isNoCache();
    }

    protected boolean canEqual(final Object other) {
        return other instanceof MetaVo;
    }

    public int hashCode() {
        Object $title = getTitle();
        int result = (59) + ($title == null ? 43 : $title.hashCode());
        Object $icon = getIcon();
        return (((result * 59) + ($icon == null ? 43 : $icon.hashCode())) * 59) + (isNoCache() ? 79 : 97);
    }

    public String toString() {
        return "MetaVo(title=" + getTitle() + ", icon=" + getIcon() + ", noCache=" + isNoCache() + ")";
    }

    public String getTitle() {
        return this.title;
    }

    public void setTitle(final String title) {
        this.title = title;
    }

    public String getIcon() {
        return this.icon;
    }

    public void setIcon(final String icon) {
        this.icon = icon;
    }

    public boolean isNoCache() {
        return this.noCache;
    }

    public void setNoCache(final boolean noCache) {
        this.noCache = noCache;
    }
}
