package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.service.InpatientRecordService;
import com.hospital.server.vo.admin.InpatientRecordQueryVo;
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
