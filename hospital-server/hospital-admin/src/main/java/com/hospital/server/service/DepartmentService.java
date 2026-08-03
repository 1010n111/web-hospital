package com.hospital.server.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.util.ObjectUtil;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.exception.CustomException;
import com.hospital.server.feign.HisRemoteService;
import com.hospital.server.mapper.DepartmentMapper;
import com.hospital.server.model.Department;
import com.hospital.server.utils.PageUtils;
import com.hospital.server.vo.RespHisDeptVo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 后台科室服务，负责科室分页查询、下拉选项构造以及 HIS 科室基础资料同步。
 */
@Service
@RequiredArgsConstructor
public class DepartmentService extends ServiceImpl<DepartmentMapper, Department> {
    private static final Logger log = LoggerFactory.getLogger(DepartmentService.class);

    private final HisRemoteService hisRemoteService;

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 按科室名称、类型、状态分页查询后台科室列表，并按页面要求控制展示顺序。
     */
    public TableDataInfo<Department> findDepartmentPageInfo(Department department) {
        LambdaQueryWrapper<Department> lqw = new LambdaQueryWrapper<Department>().likeLeft(ObjectUtil.isNotEmpty(department.getDeptName()), Department::getDeptName, department.getDeptName()).eq(ObjectUtil.isNotEmpty(department.getDeptType()), Department::getDeptType, department.getDeptType()).eq(ObjectUtil.isNotEmpty(department.getStatus()), Department::getStatus, department.getStatus());
        if (department.getOrderWay() == null || department.getOrderWay().intValue() == 1) {
            lqw.orderByAsc(Department::getIseq);
        } else {
            lqw.orderByDesc(Department::getIseq);
        }
        Page<Department> page = this.baseMapper.selectPage(PageUtils.buildPage(), lqw);
        return PageUtils.buildDataInfo(page);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 根据 HIS 科室 ID 查询本地科室，用于医生、排班和 HIS 数据转换。
     */
    public Department getDepartmentByHisId(String hisDeptId) {
        return getOne(new LambdaQueryWrapper<Department>().eq(Department::getHisDeptId, hisDeptId));
    }

    /**
     * 构造前端下拉选项，value 使用 HIS 科室 ID，label 使用本地科室名称。
     */
    public List<Map<String, Object>> getDepartmentOptions() {
        List<Map<String, Object>> list = list().stream().map(item -> {
            Map<String, Object> map = new HashMap<>();
            map.put("dictValue", item.getHisDeptId());
            map.put("dictLabel", item.getDeptName());
            return map;
        }).collect(Collectors.toList());
        return list;
    }

    /**
     * 从 HIS 同步科室基础资料；只新增本地不存在的科室，避免覆盖后台维护字段。
     */
    public synchronized void syncHis() {
        long begin = System.currentTimeMillis();
        log.info("开始同步 HIS 科室信息");
        AjaxResult<List<RespHisDeptVo>> ajaxResult = this.hisRemoteService.getHLGetAllGroups();
        if (ajaxResult == null || ajaxResult.getCode() != 0) {
            log.warn("同步 HIS 科室信息失败，hisCode={}", ajaxResult == null ? null : ajaxResult.getCode());
            throw new CustomException("同步his失败" + (ajaxResult != null ? ajaxResult.getMsg() : ""));
        }
        List<RespHisDeptVo> list = ajaxResult.getData();
        int saveCount = 0;
        for (RespHisDeptVo vo : list) {
            Department department = getDepartmentByHisId(vo.getHis_dept_id());
            if (department == null) {
                Department t = new Department();
                t.setHisDeptId(vo.getHis_dept_id());
                Department parentDep = getDepartmentByHisId(vo.getParent_id());
                t.setParentId(Integer.valueOf(parentDep != null ? parentDep.getId().intValue() : 0));
                t.setDeptName(vo.getDept_name());
                t.setCode(vo.getCode());
                t.setDeptType(Integer.valueOf(vo.getDept_type() == null ? 0 : vo.getDept_type().intValue()));
                t.setIntroduction(vo.getIntroduction());
                t.setPosition(vo.getPosition());
                t.setTelephone(vo.getTelephone());
                t.setStatus(vo.getSts());
                save(t);
                saveCount++;
            }
        }
        log.info("结束同步 HIS 科室信息，hisCount={}，新增数量={}，耗时={}ms", list == null ? 0 : list.size(), saveCount, System.currentTimeMillis() - begin);
    }
}
