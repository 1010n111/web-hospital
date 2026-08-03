package com.hospital.server.model.vo;

import lombok.Data;

import java.util.Map;

/**
 * 消息发送入参。
 */
@Data
public class SendMessageVO {
    /** 消息模板标识。 */
    private String key;
    /** 患者证件号。 */
    private String patientCardNo;
    /** 模板参数。 */
    private Map<String, Object> params;

}
