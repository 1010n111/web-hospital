package com.xinhis.hospital.vo;

import lombok.Data;

/**
 * 核酸检测相关 HIS 接口的基础请求对象，除业务数据外可携带库标识。
 */
@Data
public class ReqBaseTestVo<T> extends InputObject {
    /** HIS 数据库标识，当前调用方通常传空字符串。 */
    private String db;

    public ReqBaseTestVo() {
    }

    public ReqBaseTestVo(T t) {
        super.setData(t);
    }
}
