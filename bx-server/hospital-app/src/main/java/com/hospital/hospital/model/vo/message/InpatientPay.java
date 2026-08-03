package com.hospital.server.model.vo.message;

import lombok.Data;

/**
 * 住院缴费消息视图。
 */
@Data
public class InpatientPay {
    /** 消息模板标识。 */
    private String key;
    /** 患者证件号。 */
    private String patientCardNo;
    /** 住院号。 */
    private String inpatientNo;
    /** 余额。 */
    private String balance;

}
