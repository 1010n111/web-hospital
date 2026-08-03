package com.hospital.server.model.vo;

import lombok.Data;

/**
 * 患者关系展示VO。
 * 敏感业务数据，日志中不要直接打印完整DTO。
 */
@Data
public class PatientRelationshipVo {
    /** 关系值 */
    private Integer val;
    /** 关系名称 */
    private String text;

}
