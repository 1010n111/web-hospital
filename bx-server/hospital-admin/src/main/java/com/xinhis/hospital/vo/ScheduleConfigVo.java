package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 排班配置参数视图对象。
 */
@Data
public class ScheduleConfigVo implements Serializable {
    /** 配置编号。 */
    private Integer id;

    /** 出诊类型。 */
    private Integer visitType;

    /** 开始时间。 */
    private String beginTime;

    /** 结束时间。 */
    private String endTime;

    /** 总号源数量。 */
    private Integer totalNum;

    /** 号源间隔分钟数。 */
    private Integer intervalMin;

    /** 状态。 */
    private Integer status;

}
