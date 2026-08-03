package com.xinhis.hospital.service.weapp;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.core.Assert;
import com.xinhis.hospital.core.IntHelper;
import com.xinhis.hospital.mapper.DepartmentMapper;
import com.xinhis.hospital.model.Department;
import com.xinhis.hospital.model.Doctor;
import com.xinhis.hospital.model.vo.DepartmentServiceVO;
import org.springframework.stereotype.Service;
import org.springframework.util.CollectionUtils;
import org.springframework.util.StringUtils;

import javax.annotation.Resource;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class DepartmentService extends ServiceImpl<DepartmentMapper, Department> {

    @Resource
    private DoctorService doctorService;

    /* JADX WARN: Multi-variable type inference failed */
    public Map<String, Object> list(Integer parentId, Integer currentId, Integer special, String keyword) {
        LambdaQueryWrapper<Department> query = (((new LambdaQueryWrapper<Department>().likeRight(StringUtils.hasText(keyword), Department::getDeptName, keyword)).eq(Department::getStatus, 0)).eq(IntHelper.nonNull(parentId), Department::getParentId, parentId)).eq(Department::getDeptType, 1);
        if (IntHelper.isNull(parentId)) {
            query.eq(Department::getParentId, 0);
        }
        if (IntHelper.nonNull(special)) {
            query.eq(Department::getSpecial, special);
        }
        query.orderByAsc(Department::getIseq);
        List<Department> departments = this.baseMapper.selectList(query);
        List<DepartmentServiceVO.DepartmentRecord> records = departments.stream().map(DepartmentServiceVO.DepartmentRecord::newInstance).collect(Collectors.toList());
        List<Integer> ids = departments.stream().map(Department::getId).collect(Collectors.toList());
        if (!CollectionUtils.isEmpty(ids)) {
            List<Integer> hasChildrenIds = this.baseMapper.selectHasChildrenDepartmentIds(ids);
            if (!CollectionUtils.isEmpty(hasChildrenIds)) {
                records.forEach(record -> {
                    record.setHasChildren(hasChildrenIds.contains(record.getId()));
                });
            }
        }
        List<Doctor> doctorList = null;
        if (StringUtils.hasText(keyword)) {
            doctorList = this.doctorService.searchByName(keyword);
        }
        Map<String, Object> rt = new HashMap<>();
        rt.put("list", records);
        rt.put("departmentList", records);
        rt.put("doctorList", doctorList);
        if (IntHelper.nonNull(currentId)) {
            Department department = this.baseMapper.selectById(currentId);
            rt.put("detail", department);
        }
        return rt;
    }

    public Department detail(Integer departmentId) {
        Assert.notNull(departmentId, "部门ID参数不能为空");
        Department department = this.baseMapper.selectById(departmentId);
        Assert.notNull(department, "部门信息未找到");
        return department;
    }
}
