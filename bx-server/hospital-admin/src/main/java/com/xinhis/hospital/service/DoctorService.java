package com.xinhis.hospital.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.util.ObjectUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.dto.DoctorQueryDTO;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.feign.HisRemoteService;
import com.xinhis.hospital.mapper.DoctorMapper;
import com.xinhis.hospital.model.Department;
import com.xinhis.hospital.model.DepartmentDoctor;
import com.xinhis.hospital.model.Doctor;
import com.xinhis.hospital.utils.PageUtils;
import com.xinhis.hospital.vo.RespHisDetpDoctorRelationVo;
import com.xinhis.hospital.vo.RespHisDoctorVo;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;

/**
 * 后台医生服务，负责医生查询、门诊医生筛选以及 HIS 医生基础资料同步。
 */
@Service
@RequiredArgsConstructor
public class DoctorService extends ServiceImpl<DoctorMapper, Doctor> {
    private static final Logger log = LoggerFactory.getLogger(DoctorService.class);

    private final DepartmentService departmentService;

    private final HisRemoteService hisRemoteService;

    private final DepartmentDoctorService departmentDoctorService;

    /* JADX WARN: Multi-variable type inference failed */

    /**
     * 按科室、状态和医生姓名分页查询医生，并补齐页面展示所需的科室名称。
     */
    public TableDataInfo<Doctor> findPageInfo(Doctor doctor) {
        LambdaQueryWrapper<Doctor> lqw = new LambdaQueryWrapper<Doctor>().eq(StringUtils.isNotBlank(doctor.getHisDeptId()), Doctor::getHisDeptId, doctor.getHisDeptId()).eq(ObjectUtil.isNotEmpty(doctor.getStatus()), Doctor::getStatus, doctor.getStatus()).like(StringUtils.isNotBlank(doctor.getDoctorName()), Doctor::getDoctorName, doctor.getDoctorName());
        if (StringUtils.isNotBlank(doctor.getHisDeptId())) {
        }
        Page<Doctor> page = this.baseMapper.selectPage(PageUtils.buildPage(), lqw);
        for (Doctor d : page.getRecords()) {
            Department department = this.departmentService.getDepartmentByHisId(d.getHisDeptId());
            if (department != null) {
                d.setDeptName(department.getDeptName());
            }
        }
        return PageUtils.buildDataInfo(page);
    }

    /**
     * 按医生科室关系分页查询医生列表，限制单页大小避免后台一次性拉取过多数据。
     */
    public TableDataInfo<Doctor> findListPage(DoctorQueryDTO doctor) {
        if (doctor.getPageSize().intValue() > 100) {
            doctor.setPageSize(100);
        }
        Page<Doctor> page = this.baseMapper.selectListByDepartmentDoctor(new Page(doctor.getPageNum().intValue(), doctor.getPageSize().intValue()), doctor.getHisDeptId(), doctor.getStatus(), doctor.getDoctorName(), null, null, doctor.getOrderWay());
        return PageUtils.buildDataInfo(page);
    }

    public Page<Doctor> findListPage(Page page, String hisDeptId, String doctorName, Integer status, Integer deptId) {
        Page<Doctor> pageData = this.baseMapper.selectListByDepartmentDoctor(page, hisDeptId, status, doctorName, deptId, null, null);
        return pageData;
    }

    public Page<Doctor> findListPage(Page page, Integer deptId, List<Integer> doctorIds) {
        Page<Doctor> pageData = this.baseMapper.selectListByDepartmentDoctor(page, null, null, null, deptId, doctorIds, null);
        return pageData;
    }

    /**
     * 查询指定 HIS 科室下启用的医生，供排班列表和 HIS 数据转换使用。
     */
    public List<Doctor> getDoctorListByHisDeptId(String hisDeptId) {
        return this.baseMapper.selectListByDepartmentDoctorOutpatient(hisDeptId, 0, null, null, null, null);
    }

    public List<Doctor> getOutpatientDoctorsByDeptId(String hisDeptId) {
        return this.baseMapper.getOutpatientDoctorsByDeptId(hisDeptId);
    }

    public List<Doctor> getOutpatientDoctors() {
        return this.baseMapper.getOutpatientDoctors();
    }

    /**
     * 同步 HIS 医生与科室关系，采用全量替换方式保持关系表与 HIS 一致。
     */
    private void syncHisDepartmentDoctor() {
        log.info("开始同步 HIS 医生科室关系");
        AjaxResult<List<RespHisDetpDoctorRelationVo>> ajaxResult = this.hisRemoteService.getHLGetGroupUserRelation();
        if (ajaxResult == null || ajaxResult.getCode() != 0) {
            log.warn("同步 HIS 医生科室关系失败，hisCode={}", ajaxResult == null ? null : ajaxResult.getCode());
            throw new CustomException("同步his 医生科室关系失败" + (ajaxResult != null ? ajaxResult.getMsg() : ""));
        }
        List<RespHisDetpDoctorRelationVo> respHisDetpDoctorRelationVoList = ajaxResult.getData();
        if (respHisDetpDoctorRelationVoList.size() == 0) {
            log.info("HIS 医生科室关系为空，本次不更新关系表");
            return;
        }
        ArrayList arrayList = new ArrayList();
        respHisDetpDoctorRelationVoList.forEach(item -> {
            DepartmentDoctor departmentDoctor = new DepartmentDoctor();
            departmentDoctor.setHisDoctorId(item.getHis_doctor_id());
            departmentDoctor.setHisDeptId(item.getHis_dept_id());
            arrayList.add(departmentDoctor);
        });
        this.departmentDoctorService.getBaseMapper().deleteAll();
        this.departmentDoctorService.saveBatch(arrayList);
        log.info("结束同步 HIS 医生科室关系，关系数量={}", arrayList.size());
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional(rollbackFor = {Exception.class})
    /**
     * 从 HIS 同步医生基础资料；医生已存在时保持本地资料不被覆盖，仅新增缺失医生。
     */
    public synchronized void syncHis() {
        syncHisDepartmentDoctor();
        long begin = System.currentTimeMillis();
        log.info("开始同步 HIS 医生信息");
        AjaxResult<List<RespHisDoctorVo>> ajaxResult = this.hisRemoteService.getHLGetAlluser();
        if (ajaxResult == null || ajaxResult.getCode() != 0) {
            log.warn("同步 HIS 医生信息失败，hisCode={}", ajaxResult == null ? null : ajaxResult.getCode());
            throw new CustomException("同步his失败" + (ajaxResult != null ? ajaxResult.getMsg() : ""));
        }
        List<RespHisDoctorVo> list = ajaxResult.getData();
        ArrayList arrayList = new ArrayList();
        new ArrayList();
        for (RespHisDoctorVo vo : list) {
            if (getOne(new LambdaQueryWrapper<Doctor>().eq(Doctor::getHisDoctorId, vo.getHis_doctor_id())) == null) {
                Doctor t = new Doctor();
                t.setStatus(1);
                t.setHisDoctorId(vo.getHis_doctor_id());
                t.setHisDeptId(vo.getHis_dept_id());
                t.setDoctorName(vo.getDoctor_name());
                t.setDoctorNumber(vo.getDoc_number());
                t.setSex(vo.getSex());
                t.setProfessionalTitle(vo.getProfessional_title());
                t.setBirthday(vo.getBirthday());
                t.setWorkDate(vo.getWork_date());
                t.setSpeciality(vo.getSpeciality());
                t.setSpecial(0);
                arrayList.add(t);
            }
        }
        if (arrayList.size() > 0) {
            saveOrUpdateBatch(arrayList);
        }
        long end = System.currentTimeMillis();
        log.info("结束同步 HIS 医生信息，hisCount={}，新增数量={}，耗时={}ms", list == null ? 0 : list.size(), arrayList.size(), end - begin);
    }
}
