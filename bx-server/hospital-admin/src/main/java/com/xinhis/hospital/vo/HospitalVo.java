package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;

/**
 * 医院信息参数视图对象。
 */
@Data
public class HospitalVo implements Serializable {
    /** 医院编号。 */
    private Integer id;

    /** 医院名称。 */
    private String name;

    /** 医院简称。 */
    private String shortName;

    /** 医院编码。 */
    private String code;

    /** 医院等级。 */
    private Integer level;

    /** 医院标识图片地址。 */
    private String logo;

    /** 医院图片地址集合。 */
    private String images;

    /** 省份编码。 */
    private Integer province;

    /** 城市编码。 */
    private Integer city;

    /** 区县编码。 */
    private Integer region;

    /** 医院地址。 */
    private String address;

    /** 经度。 */
    private BigDecimal longitude;

    /** 纬度。 */
    private BigDecimal latitude;

    /** 联系电话。 */
    private String telephone;

    /** 医院简介。 */
    private String introduction;

    /** 上级医院编号。 */
    private Integer parentId;

    /** 状态。 */
    private Integer status;

}
