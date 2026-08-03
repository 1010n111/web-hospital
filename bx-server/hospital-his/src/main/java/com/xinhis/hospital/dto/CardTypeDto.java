package com.xinhis.hospital.dto;

import lombok.Data;

/**
 * HIS 证件类型 DTO，用于转换为应用侧证件类型 VO。
 */
@Data
public class CardTypeDto {
    /** HIS 证件类型标识。 */
    private Integer id;

    /** HIS 证件类型名称。 */
    private String name;

}
