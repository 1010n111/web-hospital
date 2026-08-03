package com.xinhis.hospital.vo;

import lombok.Data;
import org.springframework.format.annotation.DateTimeFormat;

import java.io.Serializable;
import java.util.Date;

/**
 * 问卷查询参数视图对象。
 */
@Data
public class QuestionnairelVo implements Serializable {
    /** 问卷编号。 */
    private Integer id;

    /** 问卷标题。 */
    private String title;

    /** 状态。 */
    private Integer status;

    /** 开始日期。 */
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date beginDate;

    /** 结束日期。 */
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date endDate;

}
