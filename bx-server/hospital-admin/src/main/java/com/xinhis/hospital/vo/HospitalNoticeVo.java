package com.xinhis.hospital.vo;

import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 医院公告参数视图对象。
 */
@Data
public class HospitalNoticeVo implements Serializable {
    /** 公告编号。 */
    private Integer id;

    /** 公告标题。 */
    private String title;

    /** 公告内容。 */
    private String content;

    /** 发布状态。 */
    private Integer publishStatus;

    /** 发布时间。 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date publishTime;

    /** 过期时间。 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date expireTime;

    /** 状态。 */
    private Integer status;

}
