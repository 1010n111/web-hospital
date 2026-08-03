package com.hospital.server.service.weapp;

import com.hospital.server.mapper.DepartmentMapper;
import com.hospital.server.mapper.DoctorMapper;
import com.hospital.server.mapper.HospitalMapper;
import com.hospital.server.mapper.HospitalNoticeMapper;
import com.hospital.server.model.Department;
import com.hospital.server.model.Doctor;
import com.hospital.server.model.Hospital;
import com.hospital.server.model.HospitalNotice;
import com.hospital.server.vo.app.HomeControllerVO;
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
