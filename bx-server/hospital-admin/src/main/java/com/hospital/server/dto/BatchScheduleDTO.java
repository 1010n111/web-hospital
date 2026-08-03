package com.hospital.server.dto;

import lombok.Data;

import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;
import java.util.List;

/**
 * 批量排班请求参数。
 *
 * <p>包含医生、科室、排班日期和各时段配置，用于后台一次性创建多天排班。</p>
 */
@Data
public class BatchScheduleDTO {

    /** 参与批量排班的医生 ID 列表。 */
    @NotNull(message = "请选择排班医生")
    private List<Integer> doctorIds;

    /** 排班所属科室 ID。 */
    @NotNull(message = "请选择科室")
    private Integer deptId;

    /** 需要生成排班的就诊日期列表。 */
    @NotNull(message = "请选择排班日期")
    @Size(min = 1, max = 100, message = "排班日期数量1-100天")
    private List<String> visitDate;

    /** 每个排班时段的号源和挂号配置。 */
    @NotNull(message = "请选择排班时段")
    private List<BatchScheduleConfigDTO> scheduleInfoConfig;

}
