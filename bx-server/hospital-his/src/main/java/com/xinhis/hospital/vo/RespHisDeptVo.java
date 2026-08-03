package com.xinhis.hospital.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * HIS 科室基础信息响应 VO。
 */
@Data
public class RespHisDeptVo implements Serializable {
    /** HIS 科室 ID。 */
    private String his_dept_id;
    /** 父级科室 ID。 */
    private String parent_id;
    /** 科室名称。 */
    private String dept_name;
    /** 科室类型。 */
    private Integer dept_type;
    /** 科室位置。 */
    private String position;
    /** 科室介绍。 */
    private String introduction;
    /** HIS 状态。 */
    private Integer sts;
    /** 科室编码。 */
    private String code;
    /** 科室联系电话。 */
    private String telephone;

}
