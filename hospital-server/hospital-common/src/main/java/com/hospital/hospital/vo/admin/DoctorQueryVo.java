package com.hospital.server.vo.admin;

import lombok.Data;

import java.util.List;

/**
 * 医生查询 VO。
 * <p>
 * 该类用于封装筛选条件，可能包含过滤条件、业务状态等信息，
 * 不建议整体打印到日志中。
 */
@Data
public class DoctorQueryVo {
    /** 科室类型集合。 */
    private List<Integer> deptTypes;
    /** 科室状态。 */
    private Integer depStatus;
    /** 医生状态。 */
    private Integer docStatus;
    /** 是否显示到医生选择列表。 */
    private Integer docSelectDisplay;

}
