package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 排班复制参数视图对象。
 */
@Data
public class CopyVo implements Serializable {
    /** 源排班或配置编号。 */
    private Integer id;

    /** 复制类型。 */
    private Integer copyType;

    /** 目标复制日期集合。 */
    private String copyDates;

}
