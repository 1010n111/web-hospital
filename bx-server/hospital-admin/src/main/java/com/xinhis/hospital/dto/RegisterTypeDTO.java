package com.xinhis.hospital.dto;

import lombok.Data;

import javax.validation.constraints.Max;
import javax.validation.constraints.Min;
import javax.validation.constraints.NotNull;

/**
 * 挂号类型状态更新参数。
 */
@Data
public class RegisterTypeDTO {
    /** 挂号类型 ID。 */
    private Integer id;

    /** 启用状态，0 表示禁用，1 表示启用。 */
    @Max(value = 1, message = "状态错误！")
    @NotNull(message = "状态错误！")
    @Min(value = 0, message = "状态错误！")
    private Integer status;

}
