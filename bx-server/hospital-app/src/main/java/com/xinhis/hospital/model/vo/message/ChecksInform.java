package com.xinhis.hospital.model.vo.message;

import lombok.Data;

/**
 * 检查提醒消息视图。
 */
@Data
public class ChecksInform {
    /** 消息模板标识。 */
    private String key;
    /** 患者证件号。 */
    private String patientCardNo;
    /** 检查日期。 */
    private String checkDate;
    /** 检查项目。 */
    private String checkItem;
    /** 检查单号。 */
    private String checkNo;

}
