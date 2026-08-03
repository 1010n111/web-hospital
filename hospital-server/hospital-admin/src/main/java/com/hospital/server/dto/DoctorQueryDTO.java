package com.hospital.server.dto;

import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;

/**
 * 医生列表查询参数。
 *
 * <p>继承分页参数，并扩展科室、医生姓名、状态和排序方式等筛选条件。</p>
 */
@Data
@EqualsAndHashCode(callSuper = false)
@ToString(callSuper = false)
public class DoctorQueryDTO extends QueryDTO {
    /** HIS 科室 ID。 */
    private String hisDeptId;

    /** 医生姓名，支持按名称筛选。 */
    private String doctorName;

    /** 医生状态。 */
    private Integer status;

    /** 排序方式。 */
    private Integer orderWay;

}
