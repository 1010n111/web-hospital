package com.hospital.server.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;

/**
 * HIS 患者信息查询请求 VO，按证件类型和证件号查询患者档案。
 */
@Data
public class ReqPatientInfoVo {

    /** 证件号，属于敏感身份信息，不应完整写入业务日志。 */
    @JsonProperty("CredentialsNumber")
    private String CredentialsNumber;

    /** HIS 证件类型 ID。 */
    @JsonProperty("CredentialsTypeID")
    private int CredentialsTypeID;

}
