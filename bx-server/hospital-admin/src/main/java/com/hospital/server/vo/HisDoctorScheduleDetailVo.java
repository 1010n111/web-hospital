package com.hospital.server.vo;

import lombok.Data;

/**
 * HIS 医生排班明细视图对象。
 */
@Data
public class HisDoctorScheduleDetailVo {
    /** 排班明细编号。 */
    private String id;

    /** 排班编号。 */
    private String scheduleId;

    /** 医院编号。 */
    private String hospitalId;

    /** 科室编号。 */
    private String deptId;

    /** 科室名称。 */
    private String deptName;

    /** 医生编号。 */
    private String doctorId;

    /** 医生姓名。 */
    private String doctorName;

    /** 出诊日期。 */
    private String visitDate;

    /** 时段类型。 */
    private String timeType;

    /** 开始时间。 */
    private String beginTime;

    /** 结束时间。 */
    private String endTime;

    /** 号别。 */
    private String kind;

    /** 费用。 */
    private Integer fee;

    /** 总号源数量。 */
    private Integer total;

    /** 剩余号源数量。 */
    private Integer remain;

    /** 序号。 */
    private Integer sno;

    /** 状态。 */
    private String status;

    /** 创建时间。 */
    private String createTime;

    /** 创建人编号。 */
    private String creatorId;

    /** 创建人名称。 */
    private String creatorName;

    /** 更新时间。 */
    private String updateTime;

    /** 更新人编号。 */
    private String updaterId;

    /** 更新人名称。 */
    private String updaterName;

    /** 删除标识。 */
    private String isDelete;

}
