package com.xinhis.hospital.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.mapper.PatientMapper;
import com.xinhis.hospital.model.Patient;
import com.xinhis.hospital.utils.PageUtils;
import org.springframework.stereotype.Service;

import java.util.Map;

/**
 * 后台患者档案查询服务，仅用于分页检索患者信息，不输出患者隐私日志。
 */
@Service
public class PatientService extends ServiceImpl<PatientMapper, Patient> {
    /**
     * 分页查询患者列表，查询条件直接交由 mapper 处理。
     */
    public TableDataInfo getPatientPageInfo(Patient patient) {
        Page<Map<String, Object>> page = this.baseMapper.getPatientList(PageUtils.buildPage(), patient);
        return PageUtils.buildDataInfo(page);
    }
}
