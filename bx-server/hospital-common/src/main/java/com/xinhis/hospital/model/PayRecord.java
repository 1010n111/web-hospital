package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

/**
 * 支付记录实体。
 *
 * <p>订单号、交易号、支付金额及 HIS 相关字段均属于敏感业务数据，日志中不要输出完整对象。</p>
 */
@TableName("t_pay_record")
@Data
public class PayRecord implements Serializable {

    private static final long serialVersionUID = 1;
    /** 主键ID。 */
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** 用户ID。 */
    @TableField("user_id")
    private Integer userId;
    /** 患者ID。 */
    @TableField("patient_id")
    private Integer patientId;
    /** 订单号，敏感业务标识。 */
    @TableField("order_id")
    private String orderId;
    /** 外部交易号，敏感业务标识。 */
    @TableField("out_trade_no")
    private String outTradeNo;
    /** 支付标题。 */
    @TableField("pay_title")
    private String payTitle;
    /** 支付总金额。 */
    @TableField("pay_amount")
    private BigDecimal payAmount;
    /** 费用总额。 */
    @TableField("fee_sumamt")
    private BigDecimal feeSumamt;
    /** 个人账户支付金额。 */
    @TableField("psn_acct_pay")
    private BigDecimal psnAcctPay;
    /** 基金支付金额。 */
    @TableField("fund_pay")
    private BigDecimal fundPay;
    /** 预存金额。 */
    @TableField("deposit")
    private BigDecimal deposit;
    /** HIS/医疗业务金额字段。 */
    @TableField("comm_medical_amt")
    private String commMedicalAmt;
    /** 支付时间。 */
    @TableField("pay_time")
    private Date payTime;
    /** 支付状态。 */
    @TableField("pay_state")
    private Integer payState;
    /** 支付类型。 */
    @TableField("pay_type")
    private Integer payType;
    /** 支付模式。 */
    @TableField("pay_model")
    private Integer payModel;
    /** 代理订单号。 */
    @TableField("agt_ord_num")
    private String agtOrdNum;
    /** 支付完成时间。 */
    @TableField("time_end")
    private Date timeEnd;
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

    public PayRecord(final Integer id, final Integer userId, final Integer patientId, final String orderId, final String outTradeNo, final String payTitle, final BigDecimal payAmount, final BigDecimal feeSumamt, final BigDecimal psnAcctPay, final BigDecimal fundPay, final BigDecimal deposit, final String commMedicalAmt, final Date payTime, final Integer payState, final Integer payType, final Integer payModel, final String agtOrdNum, final Date timeEnd, final Integer syncStatus, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.userId = userId;
        this.patientId = patientId;
        this.orderId = orderId;
        this.outTradeNo = outTradeNo;
        this.payTitle = payTitle;
        this.payAmount = payAmount;
        this.feeSumamt = feeSumamt;
        this.psnAcctPay = psnAcctPay;
        this.fundPay = fundPay;
        this.deposit = deposit;
        this.commMedicalAmt = commMedicalAmt;
        this.payTime = payTime;
        this.payState = payState;
        this.payType = payType;
        this.payModel = payModel;
        this.agtOrdNum = agtOrdNum;
        this.timeEnd = timeEnd;
        this.syncStatus = syncStatus;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public PayRecord() {
    }

}
