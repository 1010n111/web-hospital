package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.service.PayRecordService;
import com.xinhis.hospital.vo.PayRecordVo;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 缴费记录查询接口。
 */
@RequestMapping({"/t/pay-record"})
@RestController
@RequiredArgsConstructor
public class PayRecordController extends BaseController {

    private final PayRecordService payRecordService;

    /**
     * 查询缴费记录列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:pay-record:list')")
    public TableDataInfo list(PayRecordVo payRecordVo) {
        return this.payRecordService.getPayRecordPageInfo(payRecordVo);
    }
}
