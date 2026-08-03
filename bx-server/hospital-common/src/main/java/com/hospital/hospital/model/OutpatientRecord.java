package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import org.apache.commons.lang3.StringUtils;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Arrays;
import java.util.Date;

@TableName("t_outpatient_record")
@Data
/**
 * 门诊记录实体。
 * <p>用于保存门诊缴费、HIS 对接和同步状态信息，日志中不要完整输出病历、患者、卡号、手机号、HIS 编号等字段值。</p>
 */
public class OutpatientRecord implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    @TableField("user_id")
    private Integer userId;
    @TableField("patient_id")
    private Integer patientId;
    /** 订单号，属于支付链路敏感信息，建议脱敏。 */
    @TableField("order_id")
    private String orderId;
    /** 第三方支付单号，属于支付链路敏感信息，建议脱敏。 */
    @TableField("out_trade_no")
    private String outTradeNo;
    /** HIS 挂号号，属于对接标识，避免完整日志化。 */
    @TableField("his_register_id")
    private String hisRegisterId;
    /** HIS 门诊号，属于患者敏感标识，避免完整日志化。 */
    @TableField("his_patient_mz_no")
    private String hisPatientMzNo;
    @TableField("dept_name")
    private String deptName;
    @TableField("doctor_name")
    private String doctorName;
    @TableField("fee_fill_date")
    private Date feeFillDate;
    @TableField("fee_bill_ids")
    private String feeBillIds;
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
    @TableField("fee_bill_id")
    private String feeBillId;

    public OutpatientRecord(final Integer id, final Integer userId, final Integer patientId, final String orderId, final String outTradeNo, final String hisRegisterId, final String hisPatientMzNo, final String deptName, final String doctorName, final Date feeFillDate, final String feeBillIds, final Integer payModel, final BigDecimal payAmount, final Date payTime, final Integer status, final Integer syncStatus, final String createBy, final Date createTime, final String updateBy, final Date updateTime, final String feeBillId) {
        this.id = id;
        this.userId = userId;
        this.patientId = patientId;
        this.orderId = orderId;
        this.outTradeNo = outTradeNo;
        this.hisRegisterId = hisRegisterId;
        this.hisPatientMzNo = hisPatientMzNo;
        this.deptName = deptName;
        this.doctorName = doctorName;
        this.feeFillDate = feeFillDate;
        this.feeBillIds = feeBillIds;
        this.payModel = payModel;
        this.payAmount = payAmount;
        this.payTime = payTime;
        this.status = status;
        this.syncStatus = syncStatus;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
        this.feeBillId = feeBillId;
    }

    public OutpatientRecord() {
    }

    public boolean containFeeBillId(String feeBillId) {
        if (StringUtils.isBlank(this.feeBillIds) || StringUtils.isBlank(feeBillId)) {
            return false;
        }
        return Arrays.asList(this.feeBillIds.split(",")).contains(feeBillId);
    }
}
