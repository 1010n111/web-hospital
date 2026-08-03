package com.xinhis.hospital.service.weapp;

import com.xinhis.hospital.mapper.DepartmentMapper;
import com.xinhis.hospital.mapper.DoctorMapper;
import com.xinhis.hospital.mapper.HospitalMapper;
import com.xinhis.hospital.mapper.HospitalNoticeMapper;
import com.xinhis.hospital.model.Department;
import com.xinhis.hospital.model.Doctor;
import com.xinhis.hospital.model.Hospital;
import com.xinhis.hospital.model.HospitalNotice;
import com.xinhis.hospital.vo.app.HomeControllerVO;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Objects;

@Service
public class HomeService {
    private final HospitalMapper hospitalMapper;
    private final HospitalNoticeMapper hospitalNoticeMapper;
    private final DepartmentMapper departmentMapper;
    private final DoctorMapper doctorMapper;

    public HomeService(HospitalMapper hospitalMapper, HospitalNoticeMapper hospitalNoticeMapper, DepartmentMapper departmentMapper, DoctorMapper doctorMapper) {
        this.hospitalMapper = hospitalMapper;
        this.hospitalNoticeMapper = hospitalNoticeMapper;
        this.departmentMapper = departmentMapper;
        this.doctorMapper = doctorMapper;
    }

    public HomeControllerVO.DataRes data(Integer hospitalId) {
        Hospital hospital = this.hospitalMapper.selectById(hospitalId);
        List<HospitalNotice> noticeList = this.hospitalNoticeMapper.selectNoticeList();
        List<Department> departments = this.departmentMapper.selectBySpecial();
        List<Doctor> doctors = this.doctorMapper.selectBySpecial();
        int departmentCount = this.departmentMapper.countBySpecial();
        int doctorCount = this.doctorMapper.countBySpecial();
        return HomeControllerVO.DataRes.builder().hospital(hospital).noticeList(noticeList).departments(departments).doctors(doctors).departmentMore(departmentCount > 4).doctorMore(doctorCount > 3).build();
    }

    public Hospital hospitalDetail(Integer hospitalId) {
        if (Objects.isNull(hospitalId)) {
            return null;
        }
        return this.hospitalMapper.selectById(hospitalId);
    }
}
