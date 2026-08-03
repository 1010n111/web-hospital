package com.hospital.server.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.Data;
import org.apache.batik.apps.svgbrowser.NodeTemplates;

import java.io.Serializable;

/**
 * HIS 患者信息响应 VO，包含证件号、手机号和姓名等敏感身份字段。
 */
@Data
public class PatientInfoVo implements Serializable {

    /** 证件号，属于敏感身份信息，不应完整写入业务日志。 */
    @JsonProperty("CredentialsNumber")
    private String CredentialsNumber;

    /** 手机号，属于敏感身份信息，不应完整写入业务日志。 */
    @JsonProperty("MobileNumber")
    private String MobileNumber;

    /** 患者姓名，属于敏感身份信息，不应完整写入业务日志。 */
    @JsonProperty(NodeTemplates.NAME)
    private String Name;

    public PatientInfoVo() {
    }

    public PatientInfoVo(final String CredentialsNumber, final String MobileNumber, final String Name) {
        this.CredentialsNumber = CredentialsNumber;
        this.MobileNumber = MobileNumber;
        this.Name = Name;
    }

}
