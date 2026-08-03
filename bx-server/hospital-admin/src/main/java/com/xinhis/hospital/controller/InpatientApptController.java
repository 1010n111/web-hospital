package com.xinhis.hospital.controller;

import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.domain.TableDataInfo;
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
