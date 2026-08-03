package com.hospital.server.model.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 检验/检查深层明细VO。
 * 字段含义以结果展示为主，避免在日志中直接输出完整对象。
 */
@Data
public class RespDeepDetailVo implements Serializable {
    /** 项目英文名 */
    public String itemName;
    /** 项目中文名 */
    public String itemCName;
    /** 结果值 */
    public String result;
    /** 单位 */
    public String unit;
    /** 提示信息 */
    public String tip;
    /** 参考范围 */
    public String refRange;

}
