package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 排班明细保存参数视图对象。
 */
@Data
public class ScheduleInfoVo implements Serializable {
    /** HIS 科室编号。 */
    private String hisDeptId;

    /** 医生编号。 */
    private Integer doctorId;

    /** 本地科室编号。 */
    private Integer deptId;

    /** 出诊日期。 */
    private String visitDate;

    /** 出诊类型。 */
    private Integer visitType;

    /** 是否特需。 */
    private int special;

    /** 号源间隔分钟数。 */
    private Integer intervalMin;

    /** 总号源数量。 */
    private Integer totalNum;

    /** 挂号类型编号。 */
    private String regTypeId;

    /** 开始时间。 */
    private String beginTime;

    /** 结束时间。 */
    private String endTime;

    /** 号源来源。 */
    private Integer source;

}
