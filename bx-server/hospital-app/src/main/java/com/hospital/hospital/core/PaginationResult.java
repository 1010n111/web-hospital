package com.hospital.server.core;

import java.util.ArrayList;
import java.util.List;

/**
 * 通用分页返回对象，封装总数、列表和分页参数。
 */
public class PaginationResult<T> {
    private Long total;
    private List<T> rows = new ArrayList();
    private Integer pageIndex;
    private Integer pageSize;

    /**
     * 创建包含数据的分页结果。
     */
    public static <T> PaginationResult<T> newInstance(Long total, List<T> rows, Integer pageIndex, Integer pageSize) {
        PaginationResult<T> rt = new PaginationResult<>();
        rt.setRows(rows);
        rt.setTotal(total);
        rt.setPageIndex(pageIndex);
        rt.setPageSize(pageSize);
        return rt;
    }

    /**
     * 创建空分页结果。
     */
    public static <T> PaginationResult<T> empty(Integer pageIndex, Integer pageSize) {
        PaginationResult<T> rt = new PaginationResult<>();
        rt.setRows(new ArrayList());
        rt.setTotal(0L);
        rt.setPageIndex(pageIndex);
        rt.setPageSize(pageSize);
        return rt;
    }

    public Integer getPageIndex() {
        return this.pageIndex;
    }

    public void setPageIndex(Integer pageIndex) {
        this.pageIndex = pageIndex;
    }

    public Integer getPageSize() {
        return this.pageSize;
    }

    public void setPageSize(Integer pageSize) {
        this.pageSize = pageSize;
    }

    public Integer getTotal() {
        return Integer.valueOf(this.total.intValue());
    }

    public void setTotal(Long total) {
        this.total = total;
    }

    public List<T> getRows() {
        return this.rows;
    }

    public void setRows(List<T> rows) {
        this.rows = rows;
    }
}
