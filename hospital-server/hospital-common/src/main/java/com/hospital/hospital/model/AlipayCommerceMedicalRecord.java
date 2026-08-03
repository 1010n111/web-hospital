package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * 支付宝医保授权记录实体。
 *
 * <p>payUserId、授权号、医保卡信息均属于敏感数据，日志中禁止输出完整实体。</p>
 */
@TableName("t_alipay_commerce_medical_record")
@Data
public class AlipayCommerceMedicalRecord {

    private static final long serialVersionUID = 1;
    /** 主键ID。 */
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** 支付用户ID，敏感标识。 */
    @TableField("pay_user_id")
    private String payUserId;
    /** 支付授权号。 */
    @TableField("pay_auth_no")
    private String payAuthNo;
    /** 医保授权号。 */
    @TableField("auth_no")
    private String authNo;
    /** 医保卡机构ID。 */
    @TableField("medical_card_inst_id")
    private String medicalCardInstId;
    /** 医保卡ID。 */
    @TableField("medical_card_id")
    private String medicalCardId;
    /** 创建人。 */
    @TableField("create_by")
    private String createBy;
    /** 创建时间。 */
    @TableField("create_time")
    private Date createTime;
    /** 更新人。 */
    @TableField("update_by")
    private String updateBy;
    /** 更新时间。 */
    @TableField("update_time")
    private Date updateTime;

    public AlipayCommerceMedicalRecord(final Integer id, final String payUserId, final String payAuthNo, final String authNo, final String medicalCardInstId, final String medicalCardId, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.payUserId = payUserId;
        this.payAuthNo = payAuthNo;
        this.authNo = authNo;
        this.medicalCardInstId = medicalCardInstId;
        this.medicalCardId = medicalCardId;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public AlipayCommerceMedicalRecord() {
    }

}
