package com.hospital.server.vo.admin;

import lombok.Data;

import java.io.Serializable;

/**
 * 菜单查询 VO。
 * <p>
 * 该类用于封装查询条件，可能包含过滤条件、用户信息、业务数据等信息，
 * 不建议整体打印到日志中。
 */
@Data
public class SysMenuQueryVo implements Serializable {
    /** 用户 ID。 */
    private Long usreId;
    /** 菜单名称。 */
    private String menuName;
    /** 显示状态。 */
    private String visible;
    /** 菜单状态。 */
    private String status;

}
