package com.hospital.server.vo;

import lombok.Data;

/**
 * 就诊人关系下拉选项视图对象。
 */
@Data
public class PatientRelationshipVo {
    /** 关系值。 */
    private Integer val;

    /** 关系名称。 */
    private String text;

}
