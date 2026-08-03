package com.hospital.server.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

/**
 * HIS 新版取消挂号请求 DTO，字段名保持 HIS 接口约定的大驼峰格式。
 */
@Data
public class CancelHisRegDTO {

    /** 订单号。 */
    @JsonProperty("OrderId")
    private String OrderId;

    /** 患者姓名，属于敏感身份信息，不应完整写入业务日志。 */
    @JsonProperty("PatientName")
    private String PatientName;

    /** 联系电话，属于敏感身份信息，不应完整写入业务日志。 */
    @JsonProperty("Telephone")
    private String Telephone;

    /** 证件号，属于敏感身份信息，不应完整写入业务日志。 */
    @JsonProperty("IdCard")
    private String IdCard;

}
