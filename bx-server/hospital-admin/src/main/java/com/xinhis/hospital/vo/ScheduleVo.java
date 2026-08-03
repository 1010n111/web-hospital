package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 医生排班查询参数视图对象。
 */
@Data
public class ScheduleVo implements Serializable {
    /** HIS 科室编号。 */
    private String hisDeptId;

    /** 本地科室编号。 */
    private Integer deptId;

    /** 医生姓名。 */
    private String doctorName;

    /** 查询开始日期。 */
    private String beginDate;

}
