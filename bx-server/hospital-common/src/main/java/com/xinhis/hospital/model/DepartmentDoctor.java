package com.xinhis.hospital.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;

/**
 * 科室医生关联实体，记录 HIS 科室与 HIS 医生的对应关系。
 */
@TableName("t_department_doctor")
@Data
public class DepartmentDoctor implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** HIS 科室标识。 */
    @TableField("his_dept_id")
    private String hisDeptId;
    /** HIS 医生标识。 */
    @TableField("his_doctor_id")
    private String hisDoctorId;

    public DepartmentDoctor(final Integer id, final String hisDeptId, final String hisDoctorId) {
        this.id = id;
        this.hisDeptId = hisDeptId;
        this.hisDoctorId = hisDoctorId;
    }

    public DepartmentDoctor() {
    }

}
