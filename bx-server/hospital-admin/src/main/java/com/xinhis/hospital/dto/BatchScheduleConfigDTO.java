package com.xinhis.hospital.dto;

import com.xinhis.hospital.model.ScheduleConfig;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;

/**
 * 批量排班时段配置参数。
 *
 * <p>在基础排班配置上补充特殊号源和挂号类型信息，用于批量生成医生排班。</p>
 */
@Data
@EqualsAndHashCode(callSuper = false)
@ToString(callSuper = false)
public class BatchScheduleConfigDTO extends ScheduleConfig {
    /** 是否特殊号源。 */
    private Integer special;

    /** 挂号类型标识。 */
    private String regTypeId;

}
