package com.xinhis.hospital.domain;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.core.metadata.OrderItem;

import java.util.*;

/**
 * MyBatis-Plus 分页扩展对象，兼容实体记录与 VO 记录。
 */
public class PagePlus<T, K> implements IPage<T> {
    /**
     * 实体记录。
     */
    private List<T> records;
    /**
     * VO 记录。
     */
    private List<K> recordsVo;
    /**
     * 总数。
     */
    private long total;
    /**
     * 每页数量。
     */
    private long size;
    /**
     * 当前页。
     */
    private long current;
    /**
     * 排序项。
     */
    private List<OrderItem> orders;
    /**
     * 是否优化 count SQL。
     */
    private boolean optimizeCountSql;
    /**
     * 是否查询总数。
     */
    private boolean isSearchCount;
    /**
     * 是否命中总数。
     */
    private boolean hitCount;
    /**
     * count SQL 标识。
     */
    private String countId;
    /**
     * 最大限制。
     */
    private Long maxLimit;

    /**
     * 默认分页对象。
     */
    public PagePlus() {
        this.records = Collections.emptyList();
        this.recordsVo = Collections.emptyList();
        this.total = 0L;
        this.size = 10L;
        this.current = 1L;
        this.orders = new ArrayList();
        this.optimizeCountSql = true;
        this.isSearchCount = true;
        this.hitCount = false;
    }

    public PagePlus(long current, long size) {
        this(current, size, 0L);
    }

    /**
     * 按页码、页大小和总数构造分页对象。
     */
    public PagePlus(long current, long size, long total) {
        this(current, size, total, true);
    }

    /**
     * 按页码、页大小和是否查询总数构造分页对象。
     */
    public PagePlus(long current, long size, boolean isSearchCount) {
        this(current, size, 0L, isSearchCount);
    }

    /**
     * 按页码、页大小、总数和查询策略构造分页对象。
     */
    public PagePlus(long current, long size, long total, boolean isSearchCount) {
        this.records = Collections.emptyList();
        this.recordsVo = Collections.emptyList();
        this.total = 0L;
        this.size = 10L;
        this.current = 1L;
        this.orders = new ArrayList();
        this.optimizeCountSql = true;
        this.isSearchCount = true;
        this.hitCount = false;
        if (current > 1) {
            this.current = current;
        }
        this.size = size;
        this.total = total;
        this.isSearchCount = isSearchCount;
    }

    public static <T, K> PagePlus<T, K> of(long current, long size) {
        return of(current, size, 0L);
    }

    /**
     * 快速创建分页对象。
     */
    public static <T, K> PagePlus<T, K> of(long current, long size, long total) {
        return of(current, size, total, true);
    }

    /**
     * 快速创建分页对象并指定是否查询总数。
     */
    public static <T, K> PagePlus<T, K> of(long current, long size, boolean searchCount) {
        return of(current, size, 0L, searchCount);
    }

    /**
     * 快速创建完整分页对象。
     */
    public static <T, K> PagePlus<T, K> of(long current, long size, long total, boolean searchCount) {
        return new PagePlus<>(current, size, total, searchCount);
    }

    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof PagePlus)) {
            return false;
        }
        PagePlus<?, ?> other = (PagePlus) o;
        if (!other.canEqual(this)) {
            return false;
        }
        Object this$records = getRecords();
        Object other$records = other.getRecords();
        if (this$records == null) {
            if (other$records != null) {
                return false;
            }
        } else if (!this$records.equals(other$records)) {
            return false;
        }
        Object this$recordsVo = getRecordsVo();
        Object other$recordsVo = other.getRecordsVo();
        if (this$recordsVo == null) {
            if (other$recordsVo != null) {
                return false;
            }
        } else if (!this$recordsVo.equals(other$recordsVo)) {
            return false;
        }
        if (getTotal() != other.getTotal() || getSize() != other.getSize() || getCurrent() != other.getCurrent()) {
            return false;
        }
        Object this$orders = getOrders();
        Object other$orders = other.getOrders();
        if (this$orders == null) {
            if (other$orders != null) {
                return false;
            }
        } else if (!this$orders.equals(other$orders)) {
            return false;
        }
        if (isOptimizeCountSql() != other.isOptimizeCountSql() || isSearchCount() != other.isSearchCount() || isHitCount() != other.isHitCount()) {
            return false;
        }
        Object this$countId = getCountId();
        Object other$countId = other.getCountId();
        if (this$countId == null) {
            if (other$countId != null) {
                return false;
            }
        } else if (!this$countId.equals(other$countId)) {
            return false;
        }
        Object this$maxLimit = getMaxLimit();
        Object other$maxLimit = other.getMaxLimit();
        return Objects.equals(this$maxLimit, other$maxLimit);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof PagePlus;
    }

    public int hashCode() {
        Object $records = getRecords();
        int result = (59) + ($records == null ? 43 : $records.hashCode());
        Object $recordsVo = getRecordsVo();
        int result2 = (result * 59) + ($recordsVo == null ? 43 : $recordsVo.hashCode());
        long $total = getTotal();
        int result3 = (result2 * 59) + ((int) (($total >>> 32) ^ $total));
        long $size = getSize();
        int result4 = (result3 * 59) + ((int) (($size >>> 32) ^ $size));
        long $current = getCurrent();
        int result5 = (result4 * 59) + ((int) (($current >>> 32) ^ $current));
        Object $orders = getOrders();
        int result6 = (((((((result5 * 59) + ($orders == null ? 43 : $orders.hashCode())) * 59) + (isOptimizeCountSql() ? 79 : 97)) * 59) + (isSearchCount() ? 79 : 97)) * 59) + (isHitCount() ? 79 : 97);
        Object $countId = getCountId();
        int result7 = (result6 * 59) + ($countId == null ? 43 : $countId.hashCode());
        Object $maxLimit = getMaxLimit();
        return (result7 * 59) + ($maxLimit == null ? 43 : $maxLimit.hashCode());
    }

    public String toString() {
        return "PagePlus(records=" + getRecords() + ", recordsVo=" + getRecordsVo() + ", total=" + getTotal() + ", size=" + getSize() + ", current=" + getCurrent() + ", orders=" + getOrders() + ", optimizeCountSql=" + isOptimizeCountSql() + ", isSearchCount=" + isSearchCount() + ", hitCount=" + isHitCount() + ", countId=" + getCountId() + ", maxLimit=" + getMaxLimit() + ")";
    }

    @Override // com.baomidou.mybatisplus.core.metadata.IPage
    public List<T> getRecords() {
        return this.records;
    }

    @Override // com.baomidou.mybatisplus.core.metadata.IPage
    public PagePlus<T, K> setRecords(final List<T> records) {
        this.records = records;
        return this;
    }

    public List<K> getRecordsVo() {
        return this.recordsVo;
    }

    public PagePlus<T, K> setRecordsVo(final List<K> recordsVo) {
        this.recordsVo = recordsVo;
        return this;
    }

    @Override // com.baomidou.mybatisplus.core.metadata.IPage
    public long getTotal() {
        return this.total;
    }

    @Override // com.baomidou.mybatisplus.core.metadata.IPage
    public PagePlus<T, K> setTotal(final long total) {
        this.total = total;
        return this;
    }

    @Override // com.baomidou.mybatisplus.core.metadata.IPage
    public long getSize() {
        return this.size;
    }

    @Override // com.baomidou.mybatisplus.core.metadata.IPage
    public PagePlus<T, K> setSize(final long size) {
        this.size = size;
        return this;
    }

    @Override // com.baomidou.mybatisplus.core.metadata.IPage
    public long getCurrent() {
        return this.current;
    }

    @Override // com.baomidou.mybatisplus.core.metadata.IPage
    public PagePlus<T, K> setCurrent(final long current) {
        this.current = current;
        return this;
    }

    public List<OrderItem> getOrders() {
        return this.orders;
    }

    public PagePlus<T, K> setOrders(final List<OrderItem> orders) {
        this.orders = orders;
        return this;
    }

    public boolean isOptimizeCountSql() {
        return this.optimizeCountSql;
    }

    public PagePlus<T, K> setOptimizeCountSql(final boolean optimizeCountSql) {
        this.optimizeCountSql = optimizeCountSql;
        return this;
    }

    public boolean isSearchCount() {
        return this.isSearchCount;
    }

    public PagePlus<T, K> setSearchCount(final boolean isSearchCount) {
        this.isSearchCount = isSearchCount;
        return this;
    }

    public boolean isHitCount() {
        return this.hitCount;
    }

    public PagePlus<T, K> setHitCount(final boolean hitCount) {
        this.hitCount = hitCount;
        return this;
    }

    public String getCountId() {
        return this.countId;
    }

    public PagePlus<T, K> setCountId(final String countId) {
        this.countId = countId;
        return this;
    }

    public Long getMaxLimit() {
        return this.maxLimit;
    }

    public PagePlus<T, K> setMaxLimit(final Long maxLimit) {
        this.maxLimit = maxLimit;
        return this;
    }

    @Override // com.baomidou.mybatisplus.core.metadata.IPage
    public String countId() {
        return getCountId();
    }

    @Override // com.baomidou.mybatisplus.core.metadata.IPage
    public Long maxLimit() {
        return getMaxLimit();
    }

    public PagePlus<T, K> addOrder(OrderItem... items) {
        this.orders.addAll(Arrays.asList(items));
        return this;
    }

    /**
     * 追加排序项。
     */
    public PagePlus<T, K> addOrder(List<OrderItem> items) {
        this.orders.addAll(items);
        return this;
    }

    @Override // com.baomidou.mybatisplus.core.metadata.IPage
    public List<OrderItem> orders() {
        return getOrders();
    }

    @Override // com.baomidou.mybatisplus.core.metadata.IPage
    public boolean optimizeCountSql() {
        return this.optimizeCountSql;
    }

    /**
     * 计算总页数。
     */
    @Override // com.baomidou.mybatisplus.core.metadata.IPage
    public long getPages() {
        if (getSize() == 0) {
            return 0L;
        }
        long pages = getTotal() / getSize();
        if (getTotal() % getSize() != 0) {
            pages++;
        }
        return pages;
    }
}
