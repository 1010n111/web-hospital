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

@TableName("sys_config")
@Data
/**
 * 系统参数配置实体。
 * <p>参数值可能与环境相关，展示和排查时不要整段日志化输出。</p>
 */
public class SysConfig implements Serializable {
    private static final long serialVersionUID = 1;

    @Excel(name = "参数主键", cellType = Excel.ColumnType.NUMERIC)
    @TableId(value = "config_id", type = IdType.AUTO)
    private Long configId;

    @NotBlank(message = "参数名称不能为空")
    @Excel(name = "参数名称")
    @Size(min = 0, max = 100, message = "参数名称不能超过100个字符")
    /**
     * 参数名称。
     */
    private String configName;

    @NotBlank(message = "参数键名长度不能为空")
    @Excel(name = "参数键名")
    @Size(min = 0, max = 100, message = "参数键名长度不能超过100个字符")
    /**
     * 参数键名。
     */
    private String configKey;

    @NotBlank(message = "参数键值不能为空")
    @Excel(name = "参数键值")
    @Size(min = 0, max = 500, message = "参数键值长度不能超过500个字符")
    /**
     * 参数键值。
     */
    private String configValue;

    @Excel(name = "系统内置", readConverterExp = "Y=是,N=否")
    /**
     * 是否系统内置。
     */
    private String configType;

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

    public SysConfig setConfigId(final Long configId) {
        this.configId = configId;
        return this;
    }

    public SysConfig setConfigName(final String configName) {
        this.configName = configName;
        return this;
    }

    public SysConfig setConfigKey(final String configKey) {
        this.configKey = configKey;
        return this;
    }

    public SysConfig setConfigValue(final String configValue) {
        this.configValue = configValue;
        return this;
    }

    public SysConfig setConfigType(final String configType) {
        this.configType = configType;
        return this;
    }

    public SysConfig setCreateBy(final String createBy) {
        this.createBy = createBy;
        return this;
    }

    public SysConfig setCreateTime(final Date createTime) {
        this.createTime = createTime;
        return this;
    }

    public SysConfig setUpdateBy(final String updateBy) {
        this.updateBy = updateBy;
        return this;
    }

    public SysConfig setUpdateTime(final Date updateTime) {
        this.updateTime = updateTime;
        return this;
    }

    public SysConfig setRemark(final String remark) {
        this.remark = remark;
        return this;
    }

    public SysConfig setParams(final Map<String, Object> params) {
        this.params = params;
        return this;
    }

}
