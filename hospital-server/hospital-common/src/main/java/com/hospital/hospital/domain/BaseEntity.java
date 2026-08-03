package com.hospital.server.domain;

import com.fasterxml.jackson.annotation.JsonFormat;

import java.io.Serializable;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/**
 * 基础实体，封装通用审计、检索和扩展参数。
 */
public class BaseEntity implements Serializable {
    private static final long serialVersionUID = 1;
    /**
     * 通用查询值，可能承载业务检索条件，不要直接打印到日志。
     */
    private String searchValue;
    /**
     * 创建人。
     */
    private String createBy;

    /**
     * 创建时间。
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;
    /**
     * 更新人。
     */
    private String updateBy;

    /**
     * 更新时间。
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date updateTime;
    /**
     * 备注信息，可能包含业务说明，不要直接打印到日志。
     */
    private String remark;
    /**
     * 扩展参数，可能携带业务查询或返回数据，不要直接打印到日志。
     */
    private Map<String, Object> params = new HashMap();

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof BaseEntity)) {
            return false;
        }
        BaseEntity other = (BaseEntity) o;
        if (!other.canEqual(this)) {
            return false;
        }
        Object this$searchValue = getSearchValue();
        Object other$searchValue = other.getSearchValue();
        if (this$searchValue == null) {
            if (other$searchValue != null) {
                return false;
            }
        } else if (!this$searchValue.equals(other$searchValue)) {
            return false;
        }
        Object this$createBy = getCreateBy();
        Object other$createBy = other.getCreateBy();
        if (this$createBy == null) {
            if (other$createBy != null) {
                return false;
            }
        } else if (!this$createBy.equals(other$createBy)) {
            return false;
        }
        Object this$createTime = getCreateTime();
        Object other$createTime = other.getCreateTime();
        if (this$createTime == null) {
            if (other$createTime != null) {
                return false;
            }
        } else if (!this$createTime.equals(other$createTime)) {
            return false;
        }
        Object this$updateBy = getUpdateBy();
        Object other$updateBy = other.getUpdateBy();
        if (this$updateBy == null) {
            if (other$updateBy != null) {
                return false;
            }
        } else if (!this$updateBy.equals(other$updateBy)) {
            return false;
        }
        Object this$updateTime = getUpdateTime();
        Object other$updateTime = other.getUpdateTime();
        if (this$updateTime == null) {
            if (other$updateTime != null) {
                return false;
            }
        } else if (!this$updateTime.equals(other$updateTime)) {
            return false;
        }
        Object this$remark = getRemark();
        Object other$remark = other.getRemark();
        if (this$remark == null) {
            if (other$remark != null) {
                return false;
            }
        } else if (!this$remark.equals(other$remark)) {
            return false;
        }
        Object this$params = getParams();
        Object other$params = other.getParams();
        return Objects.equals(this$params, other$params);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof BaseEntity;
    }

    public int hashCode() {
        Object $searchValue = getSearchValue();
        int result = (59) + ($searchValue == null ? 43 : $searchValue.hashCode());
        Object $createBy = getCreateBy();
        int result2 = (result * 59) + ($createBy == null ? 43 : $createBy.hashCode());
        Object $createTime = getCreateTime();
        int result3 = (result2 * 59) + ($createTime == null ? 43 : $createTime.hashCode());
        Object $updateBy = getUpdateBy();
        int result4 = (result3 * 59) + ($updateBy == null ? 43 : $updateBy.hashCode());
        Object $updateTime = getUpdateTime();
        int result5 = (result4 * 59) + ($updateTime == null ? 43 : $updateTime.hashCode());
        Object $remark = getRemark();
        int result6 = (result5 * 59) + ($remark == null ? 43 : $remark.hashCode());
        Object $params = getParams();
        return (result6 * 59) + ($params == null ? 43 : $params.hashCode());
    }

    public String toString() {
        return "BaseEntity(searchValue=" + getSearchValue() + ", createBy=" + getCreateBy() + ", createTime=" + getCreateTime() + ", updateBy=" + getUpdateBy() + ", updateTime=" + getUpdateTime() + ", remark=" + getRemark() + ", params=" + getParams() + ")";
    }

    public String getSearchValue() {
        return this.searchValue;
    }

    public BaseEntity setSearchValue(final String searchValue) {
        this.searchValue = searchValue;
        return this;
    }

    public String getCreateBy() {
        return this.createBy;
    }

    public BaseEntity setCreateBy(final String createBy) {
        this.createBy = createBy;
        return this;
    }

    public Date getCreateTime() {
        return this.createTime;
    }

    public BaseEntity setCreateTime(final Date createTime) {
        this.createTime = createTime;
        return this;
    }

    public String getUpdateBy() {
        return this.updateBy;
    }

    public BaseEntity setUpdateBy(final String updateBy) {
        this.updateBy = updateBy;
        return this;
    }

    public Date getUpdateTime() {
        return this.updateTime;
    }

    public BaseEntity setUpdateTime(final Date updateTime) {
        this.updateTime = updateTime;
        return this;
    }

    public String getRemark() {
        return this.remark;
    }

    public BaseEntity setRemark(final String remark) {
        this.remark = remark;
        return this;
    }

    public Map<String, Object> getParams() {
        return this.params;
    }

    public BaseEntity setParams(final Map<String, Object> params) {
        this.params = params;
        return this;
    }
}
