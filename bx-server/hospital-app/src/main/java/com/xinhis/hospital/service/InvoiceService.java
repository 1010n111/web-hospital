package com.xinhis.hospital.service;

import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.vo.ReqHisInvoiceListVo;
import com.xinhis.hospital.vo.ReqHisInvoiceVo;
import com.xinhis.hospital.vo.RespHisInvoiceListVo;
import com.xinhis.hospital.vo.RespHisInvoiceVo;
import org.springframework.http.ResponseEntity;

public interface InvoiceService {
    TableDataInfo<RespHisInvoiceListVo> getInvoiceList(ReqHisInvoiceListVo reqHisInvoiceListVo);

    ResponseEntity<?> getInvoiceDetail(ReqHisInvoiceVo reqHisInvoiceVo);

    RespHisInvoiceVo getInvoiceDetailRaw(ReqHisInvoiceVo reqHisInvoiceVo);
}
