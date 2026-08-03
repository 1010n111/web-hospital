package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.web.servlet.tags.BindTag;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;


/**
 * 挂号记录实体。
 * <p>包含患者挂号、排班、费用和 HIS 对接信息，日志中不要完整输出患者、卡号、手机号、HIS 编号等敏感数据。</p>
 */
@TableName("t_register_record")
@Data
@AllArgsConstructor
@NoArgsConstructor
public class RegisterRecord implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    @TableField("user_id")
    private Integer userId;
    @TableField("patient_id")
    private Integer patientId;
    /** 患者姓名，属于个人敏感信息，日志中应脱敏。 */
    @TableField("patient_name")
    private String patientName;
    @TableField("dept_id")
    private Integer deptId;
    @TableField("dept_name")
    private String deptName;
    @TableField("doctor_id")
    private Integer doctorId;
    @TableField("doctor_name")
    private String doctorName;
    @TableField("schedule_id")
    private Integer scheduleId;
    @TableField("schedule_detail_id")
    private Integer scheduleDetailId;
    @TableField("order_id")
    private String orderId;
    @TableField("out_trade_no")
    private String outTradeNo;
    @TableField("reg_type_id")
    private String regTypeId;
    @TableField("reg_type_name")
    private String regTypeName;
    @TableField("reg_fee")
    private BigDecimal regFee;
    @TableField("check_fee")
    private BigDecimal checkFee;
    @TableField("reg_date")
    private Date regDate;
    @TableField("visit_date")
    @JsonFormat(pattern = "yyyy-MM-dd")
    private Date visitDate;
    @TableField("begin_time")
    @JsonFormat(pattern = "HH:mm")
    private Date beginTime;
    @TableField("end_time")
    @JsonFormat(pattern = "HH:mm")
    private Date endTime;
    @TableField("source")
    private Integer source;
    @TableField("booking_type")
    private Integer bookingType;
    @TableField("his_register_id")
    private String hisRegisterId;
    /** HIS 门诊号，属于患者敏感标识，避免完整日志化。 */
    @TableField("his_patient_mz_no")
    private String hisPatientMzNo;
    @TableField(BindTag.STATUS_VARIABLE_NAME)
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
    @TableField("patient_card_type")
    private Integer patientCardType;
    /** 患者卡号，属于敏感信息，避免完整日志化。 */
    @TableField("patient_card_no")
    private String patientCardNo;



}
