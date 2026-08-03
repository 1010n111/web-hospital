package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

@TableName("t_inpatient_info")
@Data
/**
 * 住院信息实体。
 * <p>保存病区、床位、余额和费用信息，日志中不要完整输出患者、病历、卡号、手机号等敏感数据。</p>
 */
public class InpatientInfo implements Serializable {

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
    @TableField("ward_group")
    private String wardGroup;
    @TableField("dept_name")
    private String deptName;
    @TableField("zy_state")
    private Integer zyState;
    @TableField("in_date")
    private Date inDate;
    /** 床位号，属于患者住院信息，按需展示。 */
    @TableField("bed_no")
    private String bedNo;
    @TableField("balance")
    private BigDecimal balance;
    @TableField("total_fee")
    private BigDecimal totalFee;
    @TableField("create_by")
    private String createBy;
    @TableField("create_time")
    private Date createTime;
    @TableField("update_by")
    private String updateBy;
    @TableField("update_time")
    private Date updateTime;

    public InpatientInfo(final Integer id, final Integer userId, final Integer patientId, final String zyRegisterId, final String admissioNum, final String wardGroup, final String deptName, final Integer zyState, final Date inDate, final String bedNo, final BigDecimal balance, final BigDecimal totalFee, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.userId = userId;
        this.patientId = patientId;
        this.zyRegisterId = zyRegisterId;
        this.admissioNum = admissioNum;
        this.wardGroup = wardGroup;
        this.deptName = deptName;
        this.zyState = zyState;
        this.inDate = inDate;
        this.bedNo = bedNo;
        this.balance = balance;
        this.totalFee = totalFee;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public InpatientInfo() {
    }

}
