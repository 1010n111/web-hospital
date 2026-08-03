package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.model.Patient;
import com.hospital.server.service.PatientService;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 患者信息查询接口。
 */
@RequestMapping({"/t/patient"})
@RestController
@RequiredArgsConstructor
public class PatientController extends BaseController {

    private final PatientService patientService;

    /**
     * 查询患者列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:patient:list')")
    public TableDataInfo list(Patient t) {
        return this.patientService.getPatientPageInfo(t);
    }
}
