package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

@TableName("t_covid19test_record")
@Data
/**
 * 新冠检测记录实体。
 * <p>记录患者、检验项目、收费和同步信息，日志中不要完整输出患者、病历、卡号、手机号和检验编号等敏感数据。</p>
 */
public class CovidTestRecord {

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
    @TableField("calc_flag")
    private int calcFlag;
    @TableField("fee_item_id")
    private String feeItemId;
    @TableField("item_check_type_id")
    private int itemCheckTypeId;
    @TableField("item_class_type_id")
    private int itemClassTypeId;
    @TableField("item_id")
    private String itemId;
    @TableField("item_sample_tube_type")
    private int itemSampleTubeType;
    @TableField("item_type_id")
    private String itemTypeID;
    @TableField("f_name")
    private String fName;
    @TableField("f_number")
    private String fNumber;
    @TableField("price")
    private BigDecimal price;
    @TableField("unit")
    private String fUnit;
    @TableField("order_id")
    private String orderId;
    /** 第三方支付单号，属于支付链路敏感信息，建议脱敏。 */
    @TableField("out_trade_no")
    private String outTradeNo;
    /** 挂号编号，属于患者业务标识，避免完整日志化。 */
    @TableField("register_id")
    private String registerId;
    /** 门诊号，属于患者敏感标识，避免完整日志化。 */
    @TableField("register_mz_no")
    private String registerMZNo;
    @TableField("source")
    private Integer source;
    @TableField("fee_bill_ids")
    private String feeBillIds;
    @TableField("pay_model")
    private Integer payModel;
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

    public CovidTestRecord(final Integer id, final Integer userId, final Integer patientId, final String patientName, final int calcFlag, final String feeItemId, final int itemCheckTypeId, final int itemClassTypeId, final String itemId, final int itemSampleTubeType, final String itemTypeID, final String fName, final String fNumber, final BigDecimal price, final String fUnit, final String orderId, final String outTradeNo, final String registerId, final String registerMZNo, final Integer source, final String feeBillIds, final Integer payModel, final Date payTime, final Integer status, final Integer syncStatus, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.userId = userId;
        this.patientId = patientId;
        this.patientName = patientName;
        this.calcFlag = calcFlag;
        this.feeItemId = feeItemId;
        this.itemCheckTypeId = itemCheckTypeId;
        this.itemClassTypeId = itemClassTypeId;
        this.itemId = itemId;
        this.itemSampleTubeType = itemSampleTubeType;
        this.itemTypeID = itemTypeID;
        this.fName = fName;
        this.fNumber = fNumber;
        this.price = price;
        this.fUnit = fUnit;
        this.orderId = orderId;
        this.outTradeNo = outTradeNo;
        this.registerId = registerId;
        this.registerMZNo = registerMZNo;
        this.source = source;
        this.feeBillIds = feeBillIds;
        this.payModel = payModel;
        this.payTime = payTime;
        this.status = status;
        this.syncStatus = syncStatus;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public CovidTestRecord() {
    }

}
