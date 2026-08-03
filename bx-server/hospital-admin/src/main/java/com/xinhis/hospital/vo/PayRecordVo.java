package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 支付记录查询参数视图对象。
 */
@Data
public class PayRecordVo implements Serializable {
    /** 支付方式。 */
    private Integer payType;

    /** 支付模式。 */
    private Integer payModel;

    /** 患者或订单相关名称。 */
    private String name;

}
