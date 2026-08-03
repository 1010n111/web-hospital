package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import org.springframework.web.servlet.tags.BindTag;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

/**
 * 挂号类别配置。
 */
@TableName("t_register_type")
@Data
public class RegisterType implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    @TableField("his_reg_type_id")
    /** HIS挂号类别ID。 */
    private String hisRegTypeId;
    @TableField("name")
    /** 类别名称。 */
    private String name;
    @TableField("reg_type")
    /** 挂号类别。 */
    private Integer regType;
    @TableField("type_code")
    /** 类别编码。 */
    private String typeCode;
    @TableField("register_fee")
    /** 挂号费。 */
    private BigDecimal registerFee;
    @TableField("check_fee")
    /** 检查费。 */
    private BigDecimal checkFee;
    @TableField(BindTag.STATUS_VARIABLE_NAME)
    /** 状态。 */
    private Integer status;
    @TableField(value = "create_by", fill = FieldFill.INSERT)
    private String createBy;
    @TableField(value = "create_time", fill = FieldFill.INSERT)
    private Date createTime;
    @TableField(value = "update_by", fill = FieldFill.INSERT_UPDATE)
    private String updateBy;
    @TableField(value = "update_time", fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;

    public RegisterType(final Integer id, final String hisRegTypeId, final String name, final Integer regType, final String typeCode, final BigDecimal registerFee, final BigDecimal checkFee, final Integer status, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.hisRegTypeId = hisRegTypeId;
        this.name = name;
        this.regType = regType;
        this.typeCode = typeCode;
        this.registerFee = registerFee;
        this.checkFee = checkFee;
        this.status = status;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public RegisterType() {
    }

}
