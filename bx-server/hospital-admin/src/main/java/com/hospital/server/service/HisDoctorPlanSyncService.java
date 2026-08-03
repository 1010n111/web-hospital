package com.hospital.server.service;

import cn.hutool.core.date.DateUtil;
import cn.hutool.core.lang.Assert;
import com.google.common.collect.Lists;
import com.hospital.server.dto.DoctorPlanDTO;
import com.hospital.server.exception.CustomException;
import com.hospital.server.exception.HisRemoteException;
import com.hospital.server.feign.WrapperHisRemoteService;
import com.hospital.server.model.Doctor;
import com.hospital.server.model.ScheduleInfo;
import com.hospital.server.vo.DoctorRegisterPlan;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringUtils;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * HIS 医生排班同步服务。
 */
@Slf4j
@Service
public class HisDoctorPlanSyncService {

    private final DoctorService doctorService;

    private final ScheduleService scheduleService;

    private final WrapperHisRemoteService wrapperHisRemoteService;

    public HisDoctorPlanSyncService(DoctorService doctorService, ScheduleService scheduleService, WrapperHisRemoteService wrapperHisRemoteService) {
        this.doctorService = doctorService;
        this.scheduleService = scheduleService;
        this.wrapperHisRemoteService = wrapperHisRemoteService;
    }

    /**
     * 同步 HIS 医生排班数据。
     *
     * @return 成功保存的排班数量
     */
    public synchronized int syncHisDoctorPlan() {
        List<Doctor> doctors = doctorService.getOutpatientDoctors();
        if (doctors == null || doctors.isEmpty()) {
            log.info("未查询到可同步 HIS 排班的门诊医生");
            return 0;
        }

        Map<String, Doctor> doctorMap = buildHisDoctorMap(doctors);
        int saveCount = 0;
        for (Doctor doctor : doctors) {
            if (StringUtils.isBlank(doctor.getHisDoctorId())) {
                log.warn("医生 HIS ID 为空，跳过同步，doctorId={}", doctor.getId());
                continue;
            }

            List<DoctorRegisterPlan> doctorPlans = getHisDoctorPlans(doctor.getHisDoctorId());
            if (doctorPlans == null || doctorPlans.isEmpty()) {
                continue;
            }

            for (DoctorRegisterPlan doctorPlan : doctorPlans) {
                saveCount += saveHisDoctorPlan(doctorPlan, doctorMap);
            }
        }
        return saveCount;
    }

    private Map<String, Doctor> buildHisDoctorMap(List<Doctor> doctors) {
        Map<String, Doctor> doctorMap = new HashMap<>();
        for (Doctor doctor : doctors) {
            String hisDoctorId = doctor.getHisDoctorId();
            if (StringUtils.isBlank(hisDoctorId)) {
                continue;
            }
            if (doctorMap.containsKey(hisDoctorId)) {
                log.warn("存在重复医生 HIS ID，保留首条医生数据，hisDoctorId={}", hisDoctorId);
                continue;
            }
            doctorMap.put(hisDoctorId, doctor);
        }
        return doctorMap;
    }

    private List<DoctorRegisterPlan> getHisDoctorPlans(String hisDoctorId) {
        DoctorPlanDTO doctorPlanDTO = new DoctorPlanDTO();
        doctorPlanDTO.setDoctorHisId(hisDoctorId);
        doctorPlanDTO.setStartDate(DateUtil.today());
        doctorPlanDTO.setEndDate(DateUtil.formatDate(DateUtil.offsetDay(new java.util.Date(), 7)));
        try {
            return wrapperHisRemoteService.getDoctorPlan(doctorPlanDTO);
        } catch (HisRemoteException e) {
            log.warn("同步 HIS 医生排班失败，hisDoctorId={}，原因：{}", hisDoctorId, e.getMessage());
            return Collections.emptyList();
        }
    }

    private int saveHisDoctorPlan(DoctorRegisterPlan doctorPlan, Map<String, Doctor> doctorMap) {
        List<ScheduleInfo> scheduleInfos;
        try {
            scheduleInfos = buildScheduleInfos(doctorPlan, doctorMap);
        } catch (RuntimeException e) {
            log.warn("HIS 排班数据转换失败，doctorHisId={}，date={}，原因：{}",
                    doctorPlan == null ? null : doctorPlan.getDoctorHisId(),
                    doctorPlan == null ? null : doctorPlan.getDate(),
                    e.getMessage());
            return 0;
        }

        int saveCount = 0;
        for (ScheduleInfo scheduleInfo : scheduleInfos) {
            try {
                scheduleService.saveSchedule(scheduleInfo);
                saveCount++;
            } catch (CustomException e) {
                log.warn("保存 HIS 排班失败，doctorId={}，visitType={}，visitDate={}，原因：{}",
                        scheduleInfo.getDoctorId(), scheduleInfo.getVisitType(), DateUtil.formatDate(scheduleInfo.getVisitDate()), e.getMessage());
            }
        }
        return saveCount;
    }

    private List<ScheduleInfo> buildScheduleInfos(DoctorRegisterPlan doctorPlan, Map<String, Doctor> doctorMap) {
        Assert.notNull(doctorPlan, "HIS 排班数据不能为空");
        Doctor doctor = doctorMap.get(doctorPlan.getDoctorHisId());
        Assert.notNull(doctor, "未匹配到本地医生");
        Assert.notBlank(doctorPlan.getDate(), "出诊日期不能为空");
        Assert.notBlank(doctorPlan.getStartTime(), "开始时间不能为空");
        Assert.notBlank(doctorPlan.getEndTime(), "结束时间不能为空");

        ScheduleInfo scheduleInfo = buildBaseScheduleInfo(doctorPlan, doctor);
        if ("o".equalsIgnoreCase(doctorPlan.getAmOrPm())) {
            return splitFullDaySchedule(scheduleInfo, doctorPlan.getDate());
        }
        scheduleInfo.setVisitType(parseVisitType(doctorPlan.getAmOrPm()));
        return Lists.newArrayList(scheduleInfo);
    }

    private ScheduleInfo buildBaseScheduleInfo(DoctorRegisterPlan doctorPlan, Doctor doctor) {
        ScheduleInfo scheduleInfo = new ScheduleInfo();
        scheduleInfo.setDoctorId(doctor.getId());
        scheduleInfo.setDeptName(doctorPlan.getDepartmentName());
        scheduleInfo.setDoctorName(doctorPlan.getDoctorName());
        scheduleInfo.setRegType(isNormalRegType(doctorPlan) ? 0 : 1);
        scheduleInfo.setRegTypeId(isNormalRegType(doctorPlan)
                ? "04268c65-d749-4e31-9ffe-b79c157b38f1"
                : "2cc833a9-f5b6-48a7-b6ea-14eeba8baad3");
        scheduleInfo.setRegTypeName(doctorPlan.getDoctorsessType());
        scheduleInfo.setVisitDate(DateUtil.parse(doctorPlan.getDate(), "yyyy-MM-dd"));
        scheduleInfo.setSource(1);
        scheduleInfo.setStatus(doctorPlan.getStatus() == null ? 0 : doctorPlan.getStatus());
        scheduleInfo.setSpecial(0);
        scheduleInfo.setRegFee(isNormalRegType(doctorPlan) ? BigDecimal.ZERO : new BigDecimal("8"));
        scheduleInfo.setCheckFee(BigDecimal.ZERO);
        scheduleInfo.setTotalNum(100);
        scheduleInfo.setRemainNum(0);
        scheduleInfo.setIntervalMin(10);
        scheduleInfo.setBeginTime(DateUtil.parse(doctorPlan.getDate() + " " + doctorPlan.getStartTime(), "yyyy-MM-dd HH:mm"));
        scheduleInfo.setEndTime(DateUtil.parse(doctorPlan.getDate() + " " + doctorPlan.getEndTime(), "yyyy-MM-dd HH:mm"));
        return scheduleInfo;
    }

    private boolean isNormalRegType(DoctorRegisterPlan doctorPlan) {
        return "普通".equals(doctorPlan.getDoctorsessType());
    }

    private List<ScheduleInfo> splitFullDaySchedule(ScheduleInfo scheduleInfo, String visitDate) {
        ScheduleInfo am = copyScheduleInfo(scheduleInfo);
        ScheduleInfo pm = copyScheduleInfo(scheduleInfo);
        am.setVisitType(1);
        pm.setVisitType(2);
        am.setEndTime(DateUtil.parse(visitDate + " 12:00", "yyyy-MM-dd HH:mm"));
        pm.setBeginTime(DateUtil.parse(visitDate + " 14:00", "yyyy-MM-dd HH:mm"));
        return Lists.newArrayList(am, pm);
    }

    private ScheduleInfo copyScheduleInfo(ScheduleInfo source) {
        ScheduleInfo target = new ScheduleInfo();
        target.setDeptName(source.getDeptName());
        target.setDeptId(source.getDeptId());
        target.setDoctorName(source.getDoctorName());
        target.setDoctorId(source.getDoctorId());
        target.setRegType(source.getRegType());
        target.setRegTypeId(source.getRegTypeId());
        target.setRegTypeName(source.getRegTypeName());
        target.setVisitDate(source.getVisitDate());
        target.setBeginTime(source.getBeginTime());
        target.setEndTime(source.getEndTime());
        target.setSpecial(source.getSpecial());
        target.setRegFee(source.getRegFee());
        target.setCheckFee(source.getCheckFee());
        target.setTotalNum(source.getTotalNum());
        target.setRemainNum(source.getRemainNum());
        target.setIntervalMin(source.getIntervalMin());
        target.setSource(source.getSource());
        target.setStatus(source.getStatus());
        return target;
    }

    private Integer parseVisitType(String amOrPm) {
        if (StringUtils.isBlank(amOrPm)) {
            return 0;
        }
        String value = amOrPm.trim();
        if ("a".equalsIgnoreCase(value) || "am".equalsIgnoreCase(value) || "上午".equals(value)) {
            return 1;
        }
        if ("p".equalsIgnoreCase(value) || "pm".equalsIgnoreCase(value) || "下午".equals(value)) {
            return 2;
        }
        if ("n".equalsIgnoreCase(value) || "night".equalsIgnoreCase(value) || "晚上".equals(value)) {
            return 3;
        }
        return 0;
    }
}
