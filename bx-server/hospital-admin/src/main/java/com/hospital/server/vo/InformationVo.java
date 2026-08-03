package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 资讯信息参数视图对象。
 */
@Data
public class InformationVo implements Serializable {
    /** 资讯编号。 */
    private Integer id;

    /** 资讯标题。 */
    private String title;

    /** 资讯类型。 */
    private Integer type;

    /** 封面图片地址。 */
    private String imageUrl;

    /** 资讯内容。 */
    private String content;

    /** 状态。 */
    private Integer status;

}
