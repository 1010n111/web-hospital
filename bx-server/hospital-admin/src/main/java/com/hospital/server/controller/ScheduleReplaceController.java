package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.service.ScheduleReplaceService;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 排班替换查询接口。
 */
@RequestMapping({"/t/schedule/replace"})
@RestController
@RequiredArgsConstructor
public class ScheduleReplaceController extends BaseController {

    private final ScheduleReplaceService scheduleReplaceService;

    /**
     * 查询排班替换列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:schedule:replace:list')")
    public TableDataInfo list(Integer deptId, String doctorName) {
        return this.scheduleReplaceService.getScheduleReplacePageInfo(deptId, doctorName);
    }
}
