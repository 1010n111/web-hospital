package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * HIS 通用请求包装对象，远程接口通常将业务入参放入 {@code data} 字段提交。
 */
@Data
public class InputObject<T> implements Serializable {
    /** 实际业务请求数据。 */
    private T data;

    public InputObject() {
    }

    public InputObject(T t) {
        this.data = t;
    }
}
