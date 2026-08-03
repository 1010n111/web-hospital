package com.xinhis.hospital.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.xinhis.hospital.model.SysMenu;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 系统菜单数据持久层接口。
 */
public interface SysMenuMapper extends BaseMapper<SysMenu> {
    /**
     * 查询全部菜单权限标识。
     */
    List<String> selectMenuPerms();

    /**
     * 根据用户条件查询菜单列表。
     */
    List<SysMenu> selectMenuListByUserId(SysMenu menu);

    /**
     * 根据用户ID查询菜单权限标识。
     */
    List<String> selectMenuPermsByUserId(Long userId);

    /**
     * 查询全部菜单树。
     */
    List<SysMenu> selectMenuTreeAll();

    /**
     * 根据用户ID查询菜单树。
     */
    List<SysMenu> selectMenuTreeByUserId(Long userId);

    /**
     * 根据角色查询菜单ID列表。
     */
    List<Integer> selectMenuListByRoleId(@Param("roleId") Long roleId, @Param("menuCheckStrictly") boolean menuCheckStrictly);
}
