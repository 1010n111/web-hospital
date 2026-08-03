package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 关注记录实体，保存用户对科室或医生的关注关系。
 * 相关用户与关注数据不应被整体日志化输出。
 */
@TableName("t_follow")
@Data
public class Follow implements Serializable {

    private static final long serialVersionUID = 1;
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** 用户主键。 */
    @TableField("user_id")
    private Integer userId;
    /** 关注的科室主键。 */
    @TableField("dept_id")
    private Integer deptId;
    /** 科室名称。 */
    @TableField("dept_name")
    private String deptName;
    /** 关注的医生主键。 */
    @TableField("doctor_id")
    private Integer doctorId;
    /** 医生姓名。 */
    @TableField("doctor_name")
    private String doctorName;
    /** 关注时间。 */
    @TableField("follow_time")
    private Date followTime;
    /** 创建人。 */
    @TableField("create_by")
    private String createBy;
    /** 创建时间。 */
    @TableField("create_time")
    private Date createTime;
    /** 更新人。 */
    @TableField("update_by")
    private String updateBy;
    /** 更新时间。 */
    @TableField("update_time")
    private Date updateTime;

    public Follow(final Integer id, final Integer userId, final Integer deptId, final String deptName, final Integer doctorId, final String doctorName, final Date followTime, final String createBy, final Date createTime, final String updateBy, final Date updateTime) {
        this.id = id;
        this.userId = userId;
        this.deptId = deptId;
        this.deptName = deptName;
        this.doctorId = doctorId;
        this.doctorName = doctorName;
        this.followTime = followTime;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
    }

    public Follow() {
    }

}
