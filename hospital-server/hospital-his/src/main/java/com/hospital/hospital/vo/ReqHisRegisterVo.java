package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;

/**
 * HIS 门诊挂号请求 VO，包含患者身份、支付和挂号类型信息。
 */
@Data
public class ReqHisRegisterVo implements Serializable {
    /** 业务订单号。 */
    private String orderId;
    /** HIS 科室 ID。 */
    private String deptId;
    /** HIS 医生 ID。 */
    private String doctorId;
    /** 就诊日期。 */
    private String date;
    /** 患者姓名，属于敏感身份信息，不应完整写入业务日志。 */
    private String name;
    /** 患者性别。 */
    private String sex;
    /** 证件类型。 */
    private String cardType;
    /** 证件号，属于敏感身份信息，不应完整写入业务日志。 */
    private String cardNo;
    /** 手机号，属于敏感身份信息，不应完整写入业务日志。 */
    private String mobile;
    /** 联系地址，属于敏感身份信息，不应完整写入业务日志。 */
    private String address;
    /** 邮箱，属于敏感身份信息，不应完整写入业务日志。 */
    private String email;
    /** 支付方式。 */
    private String payModel;
    /** HIS 或聚合支付订单号。 */
    private String agtOrdNum;
    /** 支付时间。 */
    private String payTime;
    /** 挂号类型 ID。 */
    private String regTypeId;
    /** 挂号费用。 */
    private BigDecimal regFee;
    /** HIS 创建人标识。 */
    private String createUserID;

}
