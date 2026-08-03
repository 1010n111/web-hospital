package com.xinhis.hospital.vo.app;

import io.gitee.chemors.secure.ext.annotations.DesensitizationProp;
import io.gitee.chemors.secure.ext.enums.SensitiveTypeEnum;
import lombok.Data;

@Data
/**
 * 患者基础信息。
 */
public class PatientVo {
    /** 患者 ID。 */
    private Integer id;

    /** 患者姓名，属于敏感信息。 */
    @DesensitizationProp(SensitiveTypeEnum.CHINESE_NAME)
    private String name;

    /** 证件号，属于敏感信息。 */
    @DesensitizationProp(SensitiveTypeEnum.ID_CARD)
    private String cardNo;

    /**
     * 构造患者信息。
     */
    public PatientVo(final Integer id, final String name, final String cardNo) {
        this.id = id;
        this.name = name;
        this.cardNo = cardNo;
    }

    public PatientVo() {
    }

}
