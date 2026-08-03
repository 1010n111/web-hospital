package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.*;
import io.gitee.chemors.secure.ext.annotations.DesensitizationProp;
import io.gitee.chemors.secure.ext.enums.SensitiveTypeEnum;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 患者信息实体。
 *
 * <p>包含患者身份、证件号、手机号、联系地址等敏感信息，日志中禁止直接输出完整 DTO/实体。</p>
 */
@TableName("t_patient")
@Data
public class Patient implements Serializable {

    private static final long serialVersionUID = 1;
    /** 主键ID。 */
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** 关联用户ID。 */
    @TableField("user_id")
    private Integer userId;
    /** 患者姓名，敏感字段。 */
    @DesensitizationProp(value = SensitiveTypeEnum.CHINESE_NAME, sufLength = 1)
    @TableField("name")
    private String name;
    /** 证件类型。 */
    @TableField("card_type")
    private Integer cardType;
    /** 证件号码，敏感字段，禁止明文日志输出。 */
    @DesensitizationProp(value = SensitiveTypeEnum.CUSTOM, preLength = 2, sufLength = 10)
    @TableField("card_no")
    private String cardNo;
    /** 手机号，敏感字段，禁止明文日志输出。 */
    @DesensitizationProp(value = SensitiveTypeEnum.MOBILE_PHONE, preLength = 3, sufLength = 2)
    @TableField("mobile")
    private String mobile;
    /** 婚姻状况。 */
    @TableField("marital_status")
    private Integer maritalStatus;
    /** 性别。 */
    @TableField("sex")
    private Integer sex;
    /** 邮箱。 */
    @TableField("email")
    private String email;
    /** 联系地址。 */
    @TableField("address")
    private String address;
    /** 是否默认患者。 */
    @TableField("is_default")
    private Integer isDefault;
    /** 删除标记。 */
    @TableField("is_delete")
    private Integer isDelete;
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
    /** 患者与用户关系。 */
    @TableField("relationship")
    private Integer relationship;

    public Patient(final Integer id, final Integer userId, final String name, final Integer cardType, final String cardNo, final String mobile, final Integer maritalStatus, final Integer sex, final String email, final String address, final Integer isDefault, final Integer isDelete, final String createBy, final Date createTime, final String updateBy, final Date updateTime, final Integer relationship) {
        this.id = id;
        this.userId = userId;
        this.name = name;
        this.cardType = cardType;
        this.cardNo = cardNo;
        this.mobile = mobile;
        this.maritalStatus = maritalStatus;
        this.sex = sex;
        this.email = email;
        this.address = address;
        this.isDefault = isDefault;
        this.isDelete = isDelete;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
        this.relationship = relationship;
    }

    public Patient() {
    }

}
