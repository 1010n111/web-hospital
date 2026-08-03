package com.xinhis.hospital.model.vo.message;

import lombok.Data;

/**
 * 门诊缴费消息视图。
 */
@Data
public class OutpatientPay {
    /** 消息模板标识。 */
    private String key;
    /** 患者证件号。 */
    private String patientCardNo;
    /** 缴费金额。 */
    private String money;
    /** 医生姓名。 */
    private String doctor;
    /** 科室名称。 */
    private String deptName;

}
