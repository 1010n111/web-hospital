package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 科室信息参数视图对象。
 */
@Data
public class DepartmentVo implements Serializable {
    /** 科室编号。 */
    private Integer id;

    /** 科室名称。 */
    private String deptName;

    /** 科室类型。 */
    private Integer deptType;

    /** 科室图片地址。 */
    private String imageUrl;

    /** 科室联系电话。 */
    private String telephone;

    /** 科室位置。 */
    private String position;

    /** 科室简介。 */
    private String introduction;

    /** 状态。 */
    private Integer status;

    /** 是否特色科室。 */
    private Integer special;

    /** 排序号。 */
    private Integer iseq;

    /** 上级科室编号。 */
    private Integer parentId;

}
