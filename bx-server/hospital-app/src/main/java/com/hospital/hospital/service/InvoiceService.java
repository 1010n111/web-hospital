package com.hospital.server.service;

import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.vo.ReqHisInvoiceListVo;
import com.hospital.server.vo.ReqHisInvoiceVo;
import com.hospital.server.vo.RespHisInvoiceListVo;
import com.hospital.server.vo.RespHisInvoiceVo;
import org.springframework.http.ResponseEntity;

public interface InvoiceService {
    TableDataInfo<RespHisInvoiceListVo> getInvoiceList(ReqHisInvoiceListVo reqHisInvoiceListVo);

    ResponseEntity<?> getInvoiceDetail(ReqHisInvoiceVo reqHisInvoiceVo);

    RespHisInvoiceVo getInvoiceDetailRaw(ReqHisInvoiceVo reqHisInvoiceVo);
}
