package com.hospital.server.controller;

import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 住院预约接口。
 */
@RequestMapping({"/t/inpatient/appt"})
@RestController
public class InpatientApptController extends BaseController {
    /**
     * 查询住院预约列表。
     */
    @RequestMapping({"/list"})
    public TableDataInfo list() {
        return null;
    }
}
