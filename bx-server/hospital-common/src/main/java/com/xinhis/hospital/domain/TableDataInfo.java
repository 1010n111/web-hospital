package com.xinhis.hospital.domain;

import java.io.Serializable;
import java.util.List;
import java.util.Objects;

/**
 * 表格分页响应对象，封装总数、列表和状态信息。
 */
public class TableDataInfo<T> implements Serializable {
    private static final long serialVersionUID = 1;
    /**
     * 总数。
     */
    private long total;
    /**
     * 当前页数据，可能承载业务返回内容，不要直接打印到日志。
     */
    private List<T> rows;
    /**
     * 状态码。
     */
    private int code;
    /**
     * 提示消息。
     */
    private String msg;

    /**
     * 默认构造。
     */
    public TableDataInfo() {
    }

    /**
     * 按列表和总数构造表格响应。
     */
    public TableDataInfo(List<T> list, long total) {
        this.rows = list;
        this.total = total;
    }

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof TableDataInfo)) {
            return false;
        }
        TableDataInfo<?> other = (TableDataInfo) o;
        if (!other.canEqual(this) || getTotal() != other.getTotal()) {
            return false;
        }
        Object this$rows = getRows();
        Object other$rows = other.getRows();
        if (this$rows == null) {
            if (other$rows != null) {
                return false;
            }
        } else if (!this$rows.equals(other$rows)) {
            return false;
        }
        if (getCode() != other.getCode()) {
            return false;
        }
        Object this$msg = getMsg();
        Object other$msg = other.getMsg();
        return Objects.equals(this$msg, other$msg);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof TableDataInfo;
    }

    public int hashCode() {
        long $total = getTotal();
        int result = (59) + ((int) (($total >>> 32) ^ $total));
        Object $rows = getRows();
        int result2 = (((result * 59) + ($rows == null ? 43 : $rows.hashCode())) * 59) + getCode();
        Object $msg = getMsg();
        return (result2 * 59) + ($msg == null ? 43 : $msg.hashCode());
    }

    public String toString() {
        return "TableDataInfo(total=" + getTotal() + ", rows=" + getRows() + ", code=" + getCode() + ", msg=" + getMsg() + ")";
    }

    public long getTotal() {
        return this.total;
    }

    public TableDataInfo<T> setTotal(final long total) {
        this.total = total;
        return this;
    }

    public List<T> getRows() {
        return this.rows;
    }

    public TableDataInfo<T> setRows(final List<T> rows) {
        this.rows = rows;
        return this;
    }

    public int getCode() {
        return this.code;
    }

    public TableDataInfo<T> setCode(final int code) {
        this.code = code;
        return this;
    }

    public String getMsg() {
        return this.msg;
    }

    public TableDataInfo<T> setMsg(final String msg) {
        this.msg = msg;
        return this;
    }
}
