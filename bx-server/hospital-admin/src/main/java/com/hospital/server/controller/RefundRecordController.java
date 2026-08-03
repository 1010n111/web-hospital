package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.service.RefundRecordService;
import com.hospital.server.vo.RefundRecordVo;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 退费记录查询接口。
 */
@RequestMapping({"/t/refund-record"})
@RestController
@RequiredArgsConstructor
public class RefundRecordController extends BaseController {

    private final RefundRecordService refundRecordService;

    /**
     * 查询退费记录列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:refund-record:list')")
    public TableDataInfo list(RefundRecordVo refundRecordVo) {
        return this.refundRecordService.getRefundRecordPageInfo(refundRecordVo);
    }
}
