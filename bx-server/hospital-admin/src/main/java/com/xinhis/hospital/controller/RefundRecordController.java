package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.service.RefundRecordService;
import com.xinhis.hospital.vo.RefundRecordVo;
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
