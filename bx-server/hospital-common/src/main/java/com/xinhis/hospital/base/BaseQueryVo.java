package com.xinhis.hospital.base;

import java.io.Serializable;
import java.util.Objects;

public class BaseQueryVo implements Serializable {
    /** 当前用户标识。 */
    private Long userId;
    /** 页码，默认从第 1 页开始。 */
    private Integer pageNum = 1;
    /** 每页条数，默认 10 条。 */
    private Integer pageSize = 10;

    /**
     * 基础查询条件对象，承载分页与用户范围信息。
     */
    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof BaseQueryVo)) {
            return false;
        }
        BaseQueryVo other = (BaseQueryVo) o;
        if (!other.canEqual(this)) {
            return false;
        }
        Object this$userId = getUserId();
        Object other$userId = other.getUserId();
        if (this$userId == null) {
            if (other$userId != null) {
                return false;
            }
        } else if (!this$userId.equals(other$userId)) {
            return false;
        }
        Object this$pageNum = getPageNum();
        Object other$pageNum = other.getPageNum();
        if (this$pageNum == null) {
            if (other$pageNum != null) {
                return false;
            }
        } else if (!this$pageNum.equals(other$pageNum)) {
            return false;
        }
        Object this$pageSize = getPageSize();
        Object other$pageSize = other.getPageSize();
        return Objects.equals(this$pageSize, other$pageSize);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof BaseQueryVo;
    }

    public int hashCode() {
        Object $userId = getUserId();
        int result = (59) + ($userId == null ? 43 : $userId.hashCode());
        Object $pageNum = getPageNum();
        int result2 = (result * 59) + ($pageNum == null ? 43 : $pageNum.hashCode());
        Object $pageSize = getPageSize();
        return (result2 * 59) + ($pageSize == null ? 43 : $pageSize.hashCode());
    }

    /**
     * 输出查询条件摘要。
     */
    public String toString() {
        return "BaseQueryVo(userId=" + getUserId() + ", pageNum=" + getPageNum() + ", pageSize=" + getPageSize() + ")";
    }

    public Long getUserId() {
        return this.userId;
    }

    public void setUserId(final Long userId) {
        this.userId = userId;
    }

    public Integer getPageNum() {
        return this.pageNum;
    }

    public void setPageNum(final Integer pageNum) {
        this.pageNum = pageNum;
    }

    public Integer getPageSize() {
        return this.pageSize;
    }

    public void setPageSize(final Integer pageSize) {
        this.pageSize = pageSize;
    }
}
