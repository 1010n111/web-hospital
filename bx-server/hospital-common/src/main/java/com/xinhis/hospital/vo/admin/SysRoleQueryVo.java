package com.xinhis.hospital.vo.admin;

import com.xinhis.hospital.base.BaseQueryVo;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;

/**
 * 角色查询 VO。
 * <p>
 * 该类用于封装查询条件，可能包含过滤条件、用户信息、业务数据等信息，
 * 不建议整体打印到日志中。
 */
@Data
@EqualsAndHashCode(callSuper = false)
@ToString(callSuper = false)
public class SysRoleQueryVo extends BaseQueryVo {
    /** 角色名称。 */
    private String roleName;
    /** 状态。 */
    private Integer status;
    /** 角色标识。 */
    private String roleKey;
    /** 查询开始时间。 */
    private String beginTime;
    /** 查询结束时间。 */
    private String endTime;
    /** 数据范围。 */
    private String dataScope;

}
