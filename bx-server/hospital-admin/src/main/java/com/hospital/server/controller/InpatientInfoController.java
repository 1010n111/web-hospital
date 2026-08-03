package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.model.Patient;
import com.hospital.server.service.InpatientService;
import com.hospital.server.utils.PageUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 住院患者信息接口。
 */
@RequestMapping({"/t/inpatient"})
@RestController
@RequiredArgsConstructor
public class InpatientInfoController extends BaseController {

    private final InpatientService inpatientService;

    /**
     * 查询住院患者列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:inpatient:list')")
    public TableDataInfo list(Patient t) {
        return PageUtils.buildDataInfo((Page) this.inpatientService.page(PageUtils.buildPage()));
    }
}
