package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

@TableName("t_inpatient_record")
@Data
/**
 * 住院记录实体。
 * <p>包含住院缴费、对账和同步相关信息，日志中不要完整输出病历、患者、卡号、手机号、HIS 编号等字段值。</p>
 */
public class InpatientRecord implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    @TableField("user_id")
    private Integer userId;
    @TableField("patient_id")
    private Integer patientId;
    /** 住院登记号，属于敏感业务标识，避免完整日志化。 */
    @TableField("zy_register_id")
    private String zyRegisterId;
    /** 住院号，属于敏感业务标识，避免完整日志化。 */
    @TableField("admissio_num")
    private String admissioNum;
    /** 订单号，排查问题时可脱敏展示。 */
    @TableField("order_id")
    private String orderId;
    /** 第三方支付单号，排查问题时可脱敏展示。 */
    @TableField("out_trade_no")
    private String outTradeNo;
    @TableField("pay_model")
    private Integer payModel;
    @TableField("pay_amount")
    private BigDecimal payAmount;
    @TableField("pay_time")
    private Date payTime;
    @TableField("`status`")
    private Integer status;
    @TableField("sync_status")
    private Integer syncStatus;
    @TableField("create_by")
    private String createBy;
    @TableField("create_time")
    private Date createTime;
    @TableField("update_by")
    private String updateBy;
    @TableField("update_time")
    private Date updateTime;

    public InpatientRecord(final Integer id, final Integer userId, final Integer patientId, final String zyRegisterId, final String admissioNum, final String orderId, final String outTradeNo, final Integer payModel, final BigDecimal payAmount, final Date payTime, final Integer status, final Integer syncStatus, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.userId = userId;
        this.patientId = patientId;
        this.zyRegisterId = zyRegisterId;
        this.admissioNum = admissioNum;
        this.orderId = orderId;
        this.outTradeNo = outTradeNo;
        this.payModel = payModel;
        this.payAmount = payAmount;
        this.payTime = payTime;
        this.status = status;
        this.syncStatus = syncStatus;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public InpatientRecord() {
    }

}
