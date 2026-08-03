package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.model.Patient;
import com.xinhis.hospital.service.PatientService;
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
