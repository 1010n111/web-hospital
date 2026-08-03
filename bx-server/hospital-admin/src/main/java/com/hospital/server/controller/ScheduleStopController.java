package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.service.ScheduleStopService;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 停诊排班查询接口。
 */
@RequestMapping({"/t/schedule/stop"})
@RestController
@RequiredArgsConstructor
public class ScheduleStopController extends BaseController {

    private final ScheduleStopService scheduleStopService;

    /**
     * 查询停诊排班列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:schedule:stop:list')")
    public TableDataInfo list(Integer deptId, String doctorName) {
        return this.scheduleStopService.getScheduleStopPageInfo(deptId, doctorName);
    }
}
