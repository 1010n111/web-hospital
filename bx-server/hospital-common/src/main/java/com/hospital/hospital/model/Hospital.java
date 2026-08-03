package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import org.springframework.web.servlet.tags.BindTag;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

/**
 * 医院信息实体，描述医院基础资料、地理位置与展示属性。
 */
@TableName("t_hospital")
@Data
public class Hospital implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** 医院名称。 */
    @TableField("name")
    private String name;
    /** 医院简称。 */
    @TableField("short_name")
    private String shortName;
    /** 医院编码。 */
    @TableField("code")
    private String code;
    /** 医院等级。 */
    @TableField("level")
    private Integer level;
    /** 医院 Logo。 */
    @TableField("logo")
    private String logo;
    /** 医院图片。 */
    @TableField("images")
    private String images;
    /** 省份编码。 */
    @TableField("province")
    private Integer province;
    /** 城市编码。 */
    @TableField("city")
    private Integer city;
    /** 区县编码。 */
    @TableField("region")
    private Integer region;
    /** 详细地址。 */
    @TableField("address")
    private String address;
    /** 经度。 */
    @TableField("longitude")
    private BigDecimal longitude;
    /** 纬度。 */
    @TableField("latitude")
    private BigDecimal latitude;
    /** 联系电话。 */
    @TableField("telephone")
    private String telephone;
    /** 医院简介。 */
    @TableField("introduction")
    private String introduction;
    /** 上级医院。 */
    @TableField("parent_id")
    private Integer parentId;
    /** 状态。 */
    @TableField(BindTag.STATUS_VARIABLE_NAME)
    private Integer status;
    /** 创建人。 */
    @TableField(value = "create_by", fill = FieldFill.INSERT)
    private String createBy;
    /** 创建时间。 */
    @TableField(value = "create_time", fill = FieldFill.INSERT)
    private Date createTime;
    /** 更新人。 */
    @TableField(value = "update_by", fill = FieldFill.INSERT_UPDATE)
    private String updateBy;
    /** 更新时间。 */
    @TableField(value = "update_time", fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;

    public Hospital(final Integer id, final String name, final String shortName, final String code, final Integer level, final String logo, final String images, final Integer province, final Integer city, final Integer region, final String address, final BigDecimal longitude, final BigDecimal latitude, final String telephone, final String introduction, final Integer parentId, final Integer status, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.name = name;
        this.shortName = shortName;
        this.code = code;
        this.level = level;
        this.logo = logo;
        this.images = images;
        this.province = province;
        this.city = city;
        this.region = region;
        this.address = address;
        this.longitude = longitude;
        this.latitude = latitude;
        this.telephone = telephone;
        this.introduction = introduction;
        this.parentId = parentId;
        this.status = status;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public Hospital() {
    }

}
