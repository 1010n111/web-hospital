package com.xinhis.hospital.dto;

import lombok.Data;

/**
 * 通用分页查询参数。
 */
@Data
public class QueryDTO {
    /** 每页记录数。 */
    private Integer pageSize;

    /** 当前页码。 */
    private Integer pageNum;

}
