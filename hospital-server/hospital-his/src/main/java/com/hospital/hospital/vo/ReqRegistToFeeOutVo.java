package com.hospital.server.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

import java.math.BigDecimal;
import java.math.RoundingMode;

/**
 * 核酸检测挂号到结账请求 VO，包含费用、项目信息和患者联系方式。
 */
@Data
public class ReqRegistToFeeOutVo {
    /** 挂号费用，读取时统一保留两位小数。 */
    private BigDecimal regFee;

    /** HIS 检测项目 ID。 */
    @JsonProperty("FItemId")
    private String fItemId;

    /** HIS 收费项目 ID。 */
    @JsonProperty("FFeeItemId")
    private String fFeeItemId;

    /** 订单号。 */
    @JsonProperty("OrderId")
    private String orderId;
    /** 支付方式。 */
    private String payModel;

    /** HIS 就诊卡或证件号，属于敏感身份信息，不应完整写入业务日志。 */
    @JsonProperty("FICNo")
    private String fICNo;
    /** 患者姓名，属于敏感身份信息，不应完整写入业务日志。 */
    private String name;
    /** 患者性别。 */
    private String sex;
    /** 手机号，属于敏感身份信息，不应完整写入业务日志。 */
    private String mobile;
    /** 联系地址，属于敏感身份信息，不应完整写入业务日志。 */
    private String address;

    public BigDecimal getRegFee() {
        return this.regFee.setScale(2, RoundingMode.HALF_UP);
    }
}
