package com.xinhis.hospital.model.vo.message;

import lombok.Data;

import java.util.Map;

/**
 * 消息通知基础视图。
 */
@Data
public class MessageVO {
    /** 消息模板标识。 */
    private String key;
    /** 患者证件号。 */
    private String patientCardNo;
    /** 消息模板参数。 */
    private Map<String, String> params;

}
