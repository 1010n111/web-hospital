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

@TableName("sys_dict_data")
@Data
/**
 * 字典数据实体。
 */
public class SysDictData implements Serializable {
    private static final long serialVersionUID = 1;

    @Excel(name = "字典编码", cellType = Excel.ColumnType.NUMERIC)
    @TableId(value = "dict_code", type = IdType.AUTO)
    private Long dictCode;

    @Excel(name = "字典排序", cellType = Excel.ColumnType.NUMERIC)
    /**
     * 字典排序。
     */
    private Long dictSort;

    @NotBlank(message = "字典标签不能为空")
    @Excel(name = "字典标签")
    @Size(min = 0, max = 100, message = "字典标签长度不能超过100个字符")
    /**
     * 字典标签。
     */
    private String dictLabel;

    @NotBlank(message = "字典键值不能为空")
    @Excel(name = "字典键值")
    @Size(min = 0, max = 100, message = "字典键值长度不能超过100个字符")
    /**
     * 字典键值。
     */
    private String dictValue;

    @NotBlank(message = "字典类型不能为空")
    @Excel(name = "字典类型")
    @Size(min = 0, max = 100, message = "字典类型长度不能超过100个字符")
    /**
     * 字典类型编码。
     */
    private String dictType;

    @Size(min = 0, max = 100, message = "样式属性长度不能超过100个字符")
    /**
     * 样式类名。
     */
    private String cssClass;
    /**
     * 列表样式类名。
     */
    private String listClass;

    @Excel(name = "是否默认", readConverterExp = "Y=是,N=否")
    /**
     * 是否默认值。
     */
    private String isDefault;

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

    public SysDictData setDictCode(final Long dictCode) {
        this.dictCode = dictCode;
        return this;
    }

    public SysDictData setDictSort(final Long dictSort) {
        this.dictSort = dictSort;
        return this;
    }

    public SysDictData setDictLabel(final String dictLabel) {
        this.dictLabel = dictLabel;
        return this;
    }

    public SysDictData setDictValue(final String dictValue) {
        this.dictValue = dictValue;
        return this;
    }

    public SysDictData setDictType(final String dictType) {
        this.dictType = dictType;
        return this;
    }

    public SysDictData setCssClass(final String cssClass) {
        this.cssClass = cssClass;
        return this;
    }

    public SysDictData setListClass(final String listClass) {
        this.listClass = listClass;
        return this;
    }

    public SysDictData setIsDefault(final String isDefault) {
        this.isDefault = isDefault;
        return this;
    }

    public SysDictData setStatus(final String status) {
        this.status = status;
        return this;
    }

    public SysDictData setCreateBy(final String createBy) {
        this.createBy = createBy;
        return this;
    }

    public SysDictData setCreateTime(final Date createTime) {
        this.createTime = createTime;
        return this;
    }

    public SysDictData setUpdateBy(final String updateBy) {
        this.updateBy = updateBy;
        return this;
    }

    public SysDictData setUpdateTime(final Date updateTime) {
        this.updateTime = updateTime;
        return this;
    }

    public SysDictData setRemark(final String remark) {
        this.remark = remark;
        return this;
    }

    public SysDictData setParams(final Map<String, Object> params) {
        this.params = params;
        return this;
    }

    public boolean getDefault() {
        return "Y".equals(this.isDefault);
    }
}
