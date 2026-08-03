package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.service.InpatientRecordService;
import com.xinhis.hospital.vo.admin.InpatientRecordQueryVo;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 住院记录查询接口。
 */
@RequestMapping({"/t/inpatient/record"})
@RestController
@RequiredArgsConstructor
public class InpatientRecordController extends BaseController {

    private final InpatientRecordService inpatientRecordService;

    /**
     * 查询住院记录列表。
     */
    @RequestMapping({"/list"})
    public TableDataInfo list(InpatientRecordQueryVo inpatientRecordQueryVo) {
        TableDataInfo info = this.inpatientRecordService.getInpatientRecordPageInfo(inpatientRecordQueryVo);
        return info;
    }
}
