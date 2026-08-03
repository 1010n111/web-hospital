package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

/**
 * 退款记录实体。
 *
 * <p>退款单号、交易号、金额等属于敏感业务数据，日志中不要直接打印完整对象。</p>
 */
@TableName("t_refund_record")
@Data
public class RefundRecord implements Serializable {

    private static final long serialVersionUID = 1;
    /** 主键ID。 */
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** 支付记录ID。 */
    @TableField("pay_record_id")
    private Integer payRecordId;
    /** 原交易号。 */
    @TableField("out_trade_no")
    private String outTradeNo;
    /** 退款交易号。 */
    @TableField("refund_trade_no")
    private String refundTradeNo;
    /** 退款金额。 */
    @TableField("refund_amount")
    private BigDecimal refundAmount;
    /** 退款手续费。 */
    @TableField("refund_fee")
    private BigDecimal refundFee;
    /** 退款时间。 */
    @TableField("refund_time")
    private Date refundTime;
    /** 退款状态。 */
    @TableField("refund_status")
    private Integer refundStatus;
    /** 同步状态。 */
    @TableField("sync_status")
    private Integer syncStatus;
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

    public RefundRecord() {
    }

    public RefundRecord(final Integer id, final Integer payRecordId, final String outTradeNo, final String refundTradeNo, final BigDecimal refundAmount, final BigDecimal refundFee, final Date refundTime, final Integer refundStatus, final Integer syncStatus, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.payRecordId = payRecordId;
        this.outTradeNo = outTradeNo;
        this.refundTradeNo = refundTradeNo;
        this.refundAmount = refundAmount;
        this.refundFee = refundFee;
        this.refundTime = refundTime;
        this.refundStatus = refundStatus;
        this.syncStatus = syncStatus;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

}
