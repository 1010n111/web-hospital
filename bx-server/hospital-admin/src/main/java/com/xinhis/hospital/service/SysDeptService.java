package com.xinhis.hospital.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.lang.Validator;
import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.domain.TreeSelect;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.mapper.SysDeptMapper;
import com.xinhis.hospital.mapper.SysRoleMapper;
import com.xinhis.hospital.mapper.SysUserMapper;
import com.xinhis.hospital.model.SysDept;
import com.xinhis.hospital.model.SysRole;
import com.xinhis.hospital.model.SysUser;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 系统部门服务，负责组织树构建、部门层级维护和部门删除校验。
 */
@Service
@RequiredArgsConstructor
public class SysDeptService extends ServiceImpl<SysDeptMapper, SysDept> {
    private static final Logger log = LoggerFactory.getLogger(SysDeptService.class);

    private final SysRoleMapper roleMapper;

    private final SysUserMapper userMapper;

    public List<SysDept> selectDeptList(SysDept dept) {
        return this.baseMapper.selectDeptList(dept);
    }

    /**
     * 根据 parentId 和 ancestors 构造部门树，找不到根节点时返回原列表。
     */
    public List<SysDept> buildDeptTree(List<SysDept> depts) {
        List<SysDept> returnList = new ArrayList();
        List<Long> tempList = new ArrayList<>();
        Iterator<SysDept> it = depts.iterator();
        while (it.hasNext()) {
            tempList.add(it.next().getDeptId());
        }
        for (SysDept dept : depts) {
            if (!tempList.contains(dept.getParentId())) {
                recursionFn(depts, dept);
                returnList.add(dept);
            }
        }
        if (returnList.isEmpty()) {
            returnList = depts;
        }
        return returnList;
    }

    public List<TreeSelect> buildDeptTreeSelect(List<SysDept> depts) {
        List<SysDept> deptTrees = buildDeptTree(depts);
        return deptTrees.stream().map(TreeSelect::new).collect(Collectors.toList());
    }

    public List<Integer> selectDeptListByRoleId(Long roleId) {
        SysRole role = this.roleMapper.selectById(roleId);
        return this.baseMapper.selectDeptListByRoleId(roleId, role.isDeptCheckStrictly());
    }

    public SysDept selectDeptById(Long deptId) {
        return getById(deptId);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public int selectNormalChildrenDeptById(Long deptId) {
        return count(new LambdaQueryWrapper<SysDept>().eq(SysDept::getStatus, 0).apply("find_in_set({0}, ancestors)", deptId));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public boolean hasChildByDeptId(Long deptId) {
        int result = count(new LambdaQueryWrapper<SysDept>().eq(SysDept::getParentId, deptId).last("limit 1"));
        return result > 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public boolean checkDeptExistUser(Long deptId) {
        int result = this.userMapper.selectCount(new LambdaQueryWrapper<SysUser>().eq(SysUser::getDeptId, deptId)).intValue();
        return result > 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public String checkDeptNameUnique(SysDept dept) {
        Long deptId = Long.valueOf(Validator.isNull(dept.getDeptId()) ? -1L : dept.getDeptId().longValue());
        SysDept info = getOne(new LambdaQueryWrapper<SysDept>().eq(SysDept::getDeptName, dept.getDeptName()).eq(SysDept::getParentId, dept.getParentId()).last("limit 1"));
        if (Validator.isNotNull(info) && info.getDeptId().longValue() != deptId.longValue()) {
            return "1";
        }
        return "0";
    }

    public int insertDept(SysDept dept) {
        SysDept info = getById(dept.getParentId());
        if (!"0".equals(info.getStatus())) {
            throw new CustomException("部门停用，不允许新增");
        }
        dept.setAncestors(info.getAncestors() + "," + dept.getParentId());
        int rows = this.baseMapper.insert(dept);
        log.info("新增系统部门，deptId={}，parentId={}，rows={}", dept.getDeptId(), dept.getParentId(), rows);
        return rows;
    }

    /**
     * 更新部门并同步子部门 ancestors，启用子部门时同步启用父级链路。
     */
    @Transactional(rollbackFor = Exception.class)
    public int updateDept(SysDept dept) {
        SysDept newParentDept = getById(dept.getParentId());
        SysDept oldDept = getById(dept.getDeptId());
        if (Validator.isNotNull(newParentDept) && Validator.isNotNull(oldDept)) {
            String newAncestors = newParentDept.getAncestors() + "," + newParentDept.getDeptId();
            String oldAncestors = oldDept.getAncestors();
            dept.setAncestors(newAncestors);
            updateDeptChildren(dept.getDeptId(), newAncestors, oldAncestors);
        }
        int result = this.baseMapper.updateById(dept);
        if ("0".equals(dept.getStatus())) {
            updateParentDeptStatus(dept);
        }
        log.info("更新系统部门，deptId={}，parentId={}，status={}，rows={}", dept.getDeptId(), dept.getParentId(), dept.getStatus(), result);
        return result;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void updateParentDeptStatus(SysDept dept) {
        String updateBy = dept.getUpdateBy();
        SysDept dept2 = getById(dept.getDeptId());
        dept2.setUpdateBy(updateBy);
        update(null, new LambdaUpdateWrapper<SysDept>().set(StrUtil.isNotBlank(dept2.getStatus()), SysDept::getStatus, dept2.getStatus()).set(StrUtil.isNotBlank(dept2.getUpdateBy()), SysDept::getUpdateBy, dept2.getUpdateBy()).in(SysDept::getDeptId, Arrays.asList(dept2.getAncestors().split(","))));
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional(rollbackFor = Exception.class)
    public void updateDeptChildren(Long deptId, String newAncestors, String oldAncestors) {
        List<SysDept> children = list(new LambdaQueryWrapper<SysDept>().apply("find_in_set({0},ancestors)", deptId));
        for (SysDept child : children) {
            child.setAncestors(child.getAncestors().replaceFirst(oldAncestors, newAncestors));
        }
        if (!children.isEmpty()) {
            updateBatchById(children);
            log.debug("更新子部门 ancestors，deptId={}，childCount={}", deptId, children.size());
        }
    }

    public int deleteDeptById(Long deptId) {
        int rows = this.baseMapper.deleteById(deptId);
        log.info("删除系统部门，deptId={}，rows={}", deptId, rows);
        return rows;
    }

    private void recursionFn(List<SysDept> list, SysDept t) {
        List<SysDept> childList = getChildList(list, t);
        t.setChildren(childList);
        for (SysDept tChild : childList) {
            if (hasChild(list, tChild)) {
                recursionFn(list, tChild);
            }
        }
    }

    private List<SysDept> getChildList(List<SysDept> list, SysDept t) {
        List<SysDept> tlist = new ArrayList<>();
        for (SysDept n : list) {
            if (Validator.isNotNull(n.getParentId()) && n.getParentId().longValue() == t.getDeptId().longValue()) {
                tlist.add(n);
            }
        }
        return tlist;
    }

    private boolean hasChild(List<SysDept> list, SysDept t) {
        return getChildList(list, t).size() > 0;
    }
}
