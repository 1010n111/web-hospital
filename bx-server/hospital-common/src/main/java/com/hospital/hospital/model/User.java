package com.hospital.server.model;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.hospital.server.constant.Constants;
import lombok.Data;
import org.springframework.web.servlet.tags.BindTag;

import java.io.Serializable;
import java.util.Date;

/**
 * 小程序用户实体。
 *
 * <p>openid、昵称、头像等信息不应在日志中完整打印，避免泄露用户身份信息。</p>
 */
@TableName("t_user")
@Data
public class User implements Serializable {

    private static final long serialVersionUID = 1;
    /** 主键ID。 */
    @TableId(value = "id", type = IdType.AUTO)
    private Integer id;
    /** 微信 openid，敏感标识。 */
    @TableField("openid")
    private String openid;
    /** 用户昵称。 */
    @TableField("nickname")
    private String nickname;
    /** 头像地址。 */
    @TableField(Constants.JWT_AVATAR)
    private String avatar;
    /** 性别。 */
    @TableField("sex")
    private Integer sex;
    /** 来源渠道。 */
    @TableField("source")
    private Integer source;
    /** 注册时间。 */
    @TableField("register_time")
    private Date registerTime;
    /** 状态。 */
    @TableField(BindTag.STATUS_VARIABLE_NAME)
    private Integer status;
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
    /** 用户唯一标识。 */
    @TableField("uuid")
    private String uuid;

    public User(final Integer id, final String openid, final String nickname, final String avatar, final Integer sex, final Integer source, final Date registerTime, final Integer status, final String createBy, final Date createTime, final String updateBy, final Date updateTime, final String uuid) {
        this.id = id;
        this.openid = openid;
        this.nickname = nickname;
        this.avatar = avatar;
        this.sex = sex;
        this.source = source;
        this.registerTime = registerTime;
        this.status = status;
        this.createBy = createBy;
        this.createTime = createTime;
        this.updateBy = updateBy;
        this.updateTime = updateTime;
        this.uuid = uuid;
    }

    public User() {
    }

}
