package com.hospital.server.feign;

import com.hospital.server.base.AjaxResult;
import com.hospital.server.exception.HisRemoteException;
import com.hospital.server.vo.InputObject;
import com.hospital.server.vo.ReqHisInvoiceVo;
import com.hospital.server.vo.ReqHisMIPreSettlementVo;
import com.hospital.server.vo.RespHisDeptVo;
import com.hospital.server.vo.RespHisInvoiceVo;
import com.hospital.server.vo.RespHisMIPreSettlementVo;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.math.BigDecimal;
import java.util.Collections;
import java.util.List;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class WrapperHisRemoteServiceTest {

    @Mock
    private HisRemoteService hisRemoteService;

    @InjectMocks
    private WrapperHisRemoteService wrapperHisRemoteService;

    @Test
    void getHLGetAllGroupsReturnsDataWhenHisCodeIsZero() {
        RespHisDeptVo dept = new RespHisDeptVo();
        dept.setHis_dept_id("dept-001");
        dept.setDept_name("Test Department");
        List<RespHisDeptVo> expected = Collections.singletonList(dept);
        when(hisRemoteService.getHLGetAllGroups()).thenReturn(new AjaxResult<List<RespHisDeptVo>>(0, "ok", expected));

        List<RespHisDeptVo> actual = wrapperHisRemoteService.getHLGetAllGroups();

        assertSame(expected, actual);
    }

    @Test
    void getHLGetAllGroupsThrowsWhenHisCodeIsNonZero() {
        when(hisRemoteService.getHLGetAllGroups()).thenReturn(new AjaxResult<List<RespHisDeptVo>>(500, "failed", null));

        HisRemoteException exception = assertThrows(HisRemoteException.class,
                () -> wrapperHisRemoteService.getHLGetAllGroups());

        assertEquals("HIS请求错误! code=500", exception.getMessage());
    }

    @Test
    void getHLGetAllGroupsThrowsWhenHisResponseIsNull() {
        when(hisRemoteService.getHLGetAllGroups()).thenReturn(null);

        HisRemoteException exception = assertThrows(HisRemoteException.class,
                () -> wrapperHisRemoteService.getHLGetAllGroups());

        assertEquals("HIS请求错误! code=null", exception.getMessage());
    }

    @Test
    void getHLGetAllGroupsTranslatesRemoteException() {
        when(hisRemoteService.getHLGetAllGroups()).thenThrow(new IllegalStateException("remote unavailable"));

        HisRemoteException exception = assertThrows(HisRemoteException.class,
                () -> wrapperHisRemoteService.getHLGetAllGroups());

        assertEquals("remote unavailable", exception.getMessage());
    }

    @Test
    void checkMIPreSettlementParsesStringPayloadWhenHisCodeIsZero() {
        ReqHisMIPreSettlementVo request = new ReqHisMIPreSettlementVo();
        request.setRegisterId("register-001");
        String payload = "{\"payOrdId\":\"order-001\",\"ordStas\":\"0\",\"feeSumamt\":12.34}";
        when(hisRemoteService.checkMIPreSettlement(org.mockito.ArgumentMatchers.<InputObject<ReqHisMIPreSettlementVo>>any()))
                .thenReturn(new AjaxResult<String>(0, "ok", payload));

        RespHisMIPreSettlementVo actual = wrapperHisRemoteService.checkMIPreSettlement(request);

        assertEquals("order-001", actual.getPayOrdId());
        assertEquals("0", actual.getOrdStas());
        assertEquals(new BigDecimal("12.34"), actual.getFeeSumamt());
    }

    @Test
    void checkMIPreSettlementThrowsWhenStringPayloadCannotBeParsed() {
        when(hisRemoteService.checkMIPreSettlement(org.mockito.ArgumentMatchers.<InputObject<ReqHisMIPreSettlementVo>>any()))
                .thenReturn(new AjaxResult<String>(0, "ok", "not-json"));

        assertThrows(HisRemoteException.class,
                () -> wrapperHisRemoteService.checkMIPreSettlement(new ReqHisMIPreSettlementVo()));
    }

    @Test
    @SuppressWarnings({"unchecked", "rawtypes"})
    void getHLGetInvoiceAdaptsCheckoutIdToExpectedMapKey() {
        ReqHisInvoiceVo request = new ReqHisInvoiceVo();
        request.setCheckoutId("checkout-001");
        RespHisInvoiceVo response = new RespHisInvoiceVo();
        response.setInvoiceType("pdf");
        response.setInvoiceData("invoice-token");
        ArgumentCaptor<InputObject<Map<String, Object>>> captor = ArgumentCaptor.forClass(InputObject.class);
        when(hisRemoteService.getHLGetInvoice(captor.capture()))
                .thenReturn(new AjaxResult<RespHisInvoiceVo>(0, "ok", response));

        RespHisInvoiceVo actual = wrapperHisRemoteService.getHLGetInvoice(request);

        assertSame(response, actual);
        Map<String, Object> data = captor.getValue().getData();
        assertEquals("checkout-001", data.get("CheckoutId"));
        assertEquals(1, data.size());
    }
}
