package com.hospital.server.model.vo.message;

import lombok.Data;

/**
 * 卡号信息VO。
 * 含患者卡号等敏感信息，日志中不要直接打印完整DTO。
 */
@Data
public class CardIdVO {
    /** 业务键 */
    private String key;
    /** 患者卡号 */
    private String patientCardNo;
    /** 备注 */
    private String notes;

}
