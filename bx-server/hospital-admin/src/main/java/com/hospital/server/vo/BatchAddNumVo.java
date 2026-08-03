package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 批量增加号源数量参数视图对象。
 */
@Data
public class BatchAddNumVo implements Serializable {
    /** 排班或号源编号。 */
    private Integer id;

    /** 增加数量。 */
    private Integer addNum;

}
