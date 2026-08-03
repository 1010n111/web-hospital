package com.xinhis.hospital.core;

import java.util.List;

/**
 * 带扩展数据的分页返回对象。
 */
public class MyPaginationResult<T> extends PaginationResult<T> {
    /** 分页结果外的附加业务数据。 */
    public Object extData;

    /**
     * 创建带扩展字段能力的分页结果。
     */
    public static <T> MyPaginationResult<T> newInstance(Long total, List<T> rows, Integer pageIndex, Integer pageSize) {
        MyPaginationResult<T> rt = new MyPaginationResult<>();
        rt.setRows(rows);
        rt.setTotal(total);
        rt.setPageIndex(pageIndex);
        rt.setPageSize(pageSize);
        return rt;
    }

    /**
     * 获取扩展业务数据。
     */
    public Object getExtData() {
        return this.extData;
    }

    /**
     * 设置扩展业务数据。
     */
    public void setExtData(Object extData) {
        this.extData = extData;
    }
}
