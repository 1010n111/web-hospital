package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.*;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.xinhis.hospital.annotation.Excel;
import lombok.Data;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;
import java.io.Serializable;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

@TableName("sys_dict_type")
@Data
/**
 * 字典类型实体。
 */
public class SysDictType implements Serializable {
    private static final long serialVersionUID = 1;

    @Excel(name = "字典主键", cellType = Excel.ColumnType.NUMERIC)
    @TableId(value = "dict_id", type = IdType.AUTO)
    private Long dictId;

    @NotBlank(message = "字典名称不能为空")
    @Excel(name = "字典名称")
    @Size(min = 0, max = 100, message = "字典类型名称长度不能超过100个字符")
    /**
     * 字典名称。
     */
    private String dictName;

    @NotBlank(message = "字典类型不能为空")
    @Excel(name = "字典类型")
    @Size(min = 0, max = 100, message = "字典类型类型长度不能超过100个字符")
    /**
     * 字典类型编码。
     */
    private String dictType;

    @Excel(name = "状态", readConverterExp = "0=正常,1=停用")
    /**
     * 状态。
     */
    private String status;

    @TableField(fill = FieldFill.INSERT)
    private String createBy;

    @TableField(fill = FieldFill.INSERT)
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private String updateBy;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date updateTime;
    private String remark;

    @TableField(exist = false)
    private Map<String, Object> params = new HashMap();

    public SysDictType setDictId(final Long dictId) {
        this.dictId = dictId;
        return this;
    }

    public SysDictType setDictName(final String dictName) {
        this.dictName = dictName;
        return this;
    }

    public SysDictType setDictType(final String dictType) {
        this.dictType = dictType;
        return this;
    }

    public SysDictType setStatus(final String status) {
        this.status = status;
        return this;
    }

    public SysDictType setCreateBy(final String createBy) {
        this.createBy = createBy;
        return this;
    }

    public SysDictType setCreateTime(final Date createTime) {
        this.createTime = createTime;
        return this;
    }

    public SysDictType setUpdateBy(final String updateBy) {
        this.updateBy = updateBy;
        return this;
    }

    public SysDictType setUpdateTime(final Date updateTime) {
        this.updateTime = updateTime;
        return this;
    }

    public SysDictType setRemark(final String remark) {
        this.remark = remark;
        return this;
    }

    public SysDictType setParams(final Map<String, Object> params) {
        this.params = params;
        return this;
    }

}
