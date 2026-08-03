package com.hospital.server.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUtil;
import com.hospital.server.exception.CustomException;
import com.hospital.server.mapper.DoctorMapper;
import com.hospital.server.model.Doctor;
import com.hospital.server.model.Hospital;
import com.hospital.server.model.ScheduleDetail;
import com.hospital.server.model.ScheduleInfo;
import com.hospital.server.vo.HisDoctorScheduleDetailVo;
import com.hospital.server.vo.HisDoctorVo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

/**
 * 后台对 HIS 暴露的医生和当日排班查询适配服务。
 */
@Service
@RequiredArgsConstructor
public class AdminHisRemoteService {
    private static final Logger log = LoggerFactory.getLogger(AdminHisRemoteService.class);

    private final DoctorService doctorService;

    private final HospitalService hospitalService;

    private final DoctorMapper doctorMapper;

    private final ScheduleService scheduleService;

    private final ScheduleDetailService scheduleDetailService;

    /**
     * 查询指定 HIS 科室的门诊医生，并转换为 HIS 侧需要的医生视图。
     */
    public List<HisDoctorVo> getDoctors(String hisDeptId) {
        List<Doctor> list = this.doctorService.getOutpatientDoctorsByDeptId(hisDeptId);
        Hospital hospital = this.hospitalService.getDefaultHospital();
        List<HisDoctorVo> hisDoctorVoList = new ArrayList<>();
        if (list != null && list.size() > 0) {
            for (Doctor doctor : list) {
                HisDoctorVo vo = new HisDoctorVo();
                vo.setId(Integer.toString(doctor.getId().intValue()));
                vo.setHisDocId(doctor.getHisDoctorId());
                vo.setName(doctor.getDoctorName());
                vo.setImageUrl(doctor.getImageUrl());
                vo.setDocNumber(doctor.getDoctorNumber());
                vo.setSex(Integer.toString(doctor.getSex().intValue()));
                vo.setSchool(doctor.getSchool());
                vo.setWorkDate(doctor.getWorkDate() == null ? "" : DateUtil.format(doctor.getWorkDate(), "yyyy-MM-dd"));
                vo.setStatus(Integer.toString(doctor.getStatus().intValue()));
                vo.setSpeciality(doctor.getSpeciality());
                vo.setProfessionalTitle(doctor.getProfessionalTitle());
                vo.setHospitalId(hospital == null ? "" : Integer.toString(hospital.getId().intValue()));
                hisDoctorVoList.add(vo);
            }
        }
        log.debug("查询 HIS 科室医生列表，hisDeptId={}，doctorCount={}", hisDeptId, hisDoctorVoList.size());
        return hisDoctorVoList;
    }

    /**
     * 查询医生当日可挂号明细，并按 HIS 接口格式输出号源时间段。
     */
    public List<HisDoctorScheduleDetailVo> getDoctorTodayScheduleDetail(String hisDoctorId) {
        Doctor doctor = this.doctorMapper.selectByHisDoctorId(hisDoctorId);
        if (doctor == null) {
            throw new CustomException("医生不存在");
        }
        List<ScheduleInfo> scheduleInfoList = this.scheduleService.getTodayDoctorScheduleInfo(doctor.getId());
        if (scheduleInfoList == null || scheduleInfoList.size() == 0) {
            throw new CustomException("排班不存在");
        }
        List<HisDoctorScheduleDetailVo> data = new ArrayList<>();
        for (ScheduleInfo scheduleInfo : scheduleInfoList) {
            List<ScheduleDetail> scheduleDetails = this.scheduleDetailService.getScheduleDetailCommon(scheduleInfo.getId());
            if (scheduleDetails != null && scheduleDetails.size() != 0) {
                Hospital hospital = this.hospitalService.getDefaultHospital();
                int index = 1;
                for (ScheduleDetail detail : scheduleDetails) {
                    HisDoctorScheduleDetailVo vo = new HisDoctorScheduleDetailVo();
                    vo.setId(Integer.toString(detail.getId().intValue()));
                    vo.setScheduleId(Integer.toString(detail.getScheduleId().intValue()));
                    vo.setHospitalId(Integer.toString(hospital.getId().intValue()));
                    vo.setDoctorId(doctor.getHisDoctorId());
                    vo.setDoctorName(doctor.getDoctorName());
                    vo.setDeptId(doctor.getHisDeptId());
                    vo.setDeptName(doctor.getDeptName());
                    vo.setVisitDate(DateUtil.format(scheduleInfo.getVisitDate(), DatePattern.PURE_DATE_PATTERN));
                    vo.setBeginTime(DateUtil.format(detail.getBeginTime(), "HHmm"));
                    vo.setEndTime(DateUtil.format(detail.getEndTime(), "HHmm"));
                    vo.setFee(Integer.valueOf(scheduleInfo.getRegFee().intValue()));
                    vo.setTotal(detail.getTotalNum());
                    vo.setRemain(detail.getRemainNum());
                    vo.setKind(scheduleInfo.getRegTypeId());
                    vo.setTimeType(Integer.toString(scheduleInfo.getVisitType().intValue()));
                    vo.setSno(Integer.valueOf(index));
                    vo.setStatus(detail.getRemainNum().intValue() == 0 ? "1" : "0");
                    data.add(vo);
                    index++;
                }
            }
        }
        log.debug("查询 HIS 医生当日排班明细，hisDoctorId={}，detailCount={}", hisDoctorId, data.size());
        return data;
    }
}
