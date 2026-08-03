package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import com.xinhis.hospital.base.HisAjaxResult;
import com.xinhis.hospital.service.AdminHisRemoteService;
import com.xinhis.hospital.vo.HisDoctorScheduleDetailVo;
import com.xinhis.hospital.vo.HisDoctorVo;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * HIS 远程接口控制器。
 */
@RequestMapping({"/his/toHis"})
@RestController
@RequiredArgsConstructor
public class AdminHisRemoteController {

    private final AdminHisRemoteService adminHisRemoteService;

    /**
     * 获取科室医生列表。
     */
    @GetMapping({"/schedule/dept/doctors"})
    public Object getDoctors(@RequestParam("hisDeptId") String hisDeptId) {
        List<HisDoctorVo> data = this.adminHisRemoteService.getDoctors(hisDeptId);
        return HisAjaxResult.success(data);
    }

    /**
     * 获取医生当天排班明细。
     */
    @GetMapping({"/schedule/list/today"})
    public Object getTodayDoctorSchedule(@RequestParam("doctorId") String doctorId) {
        List<HisDoctorScheduleDetailVo> data = this.adminHisRemoteService.getDoctorTodayScheduleDetail(doctorId);
        return HisAjaxResult.success(data);
    }
}
