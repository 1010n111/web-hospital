package com.xinhis.hospital.feign;

import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.dto.CancelHisRegDTO;
import com.xinhis.hospital.dto.CardTypeDto;
import com.xinhis.hospital.dto.CloudFilmTestDto;
import com.xinhis.hospital.dto.DoctorPlanDTO;
import com.xinhis.hospital.vo.*;
import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

import java.util.List;
import java.util.Map;

/**
 * HIS 远程接口客户端，接口地址由 {@code his.url} 配置项提供。
 *
 * <p>本接口只声明 HIS 端点契约，统一响应校验、异常转换和安全日志由包装服务处理。</p>
 */
@FeignClient(name = "hisRemoteService", url = "${his.url}")
public interface HisRemoteService {
    /** 查询云胶片测试影像列表。 */
    @PostMapping({"/GetImageListCS"})
    AjaxResult<List<CloudFilmTestDto.cloudFilm>> getImageListCs(@RequestBody InputObject<CardNoVO> cardNoVO);

    /** 查询云胶片正式影像列表。 */
    @PostMapping({"/GetImageList"})
    AjaxResult<List<CloudFilmTestDto.cloudFilm>> getGetImageList(@RequestBody InputObject<CardNoVO> cardNoVO);

    /** 查询 HIS 全部科室。 */
    @PostMapping({"/HLGetAllGroups"})
    AjaxResult<List<RespHisDeptVo>> getHLGetAllGroups();

    /** 查询 HIS 全部医生。 */
    @PostMapping({"/HLGetAlluser"})
    AjaxResult<List<RespHisDoctorVo>> getHLGetAlluser();

    /** 查询 HIS 科室与医生关系。 */
    @PostMapping({"/HLGetGroupUserRelation"})
    AjaxResult<List<RespHisDetpDoctorRelationVo>> getHLGetGroupUserRelation();

    /** 查询 HIS 挂号类型。 */
    @PostMapping({"/GetHisRegTypes"})
    AjaxResult<List<RespHisRegTypesVo>> getHisRegTypes();

    /** 发起门诊挂号。 */
    @PostMapping({"/HLRegister"})
    AjaxResult<RespHisRegisterVo> hisRegister(@RequestBody InputObject<ReqHisRegisterVo> inputObject);

    /** 发起门诊预约挂号。 */
    @PostMapping({"/HLBookingRegisterNew"})
    AjaxResult<RespHisRegisterVo> hisBookingRegister(@RequestBody InputObject<ReqHisBookingRegisterVo> inputObject);

    /** 取消门诊挂号。 */
    @PostMapping({"/HL_CancelRegistration"})
    AjaxResult cancelHisRegister(@RequestBody InputObject<ReqHisCancelRegisterVo> inputObject);

    /** 取消门诊预约挂号。 */
    @PostMapping({"/HL_CancelBookingRegistration"})
    AjaxResult cancelBookingRegistration(@RequestBody InputObject<ReqHisCancelRegisterVo> inputObject);

    /** 查询门诊待缴费记录。 */
    @PostMapping({"/HL_GetMZToBeChargedList"})
    AjaxResult<List<RespHisMzChargedVo>> getMZToBeChargedList(@RequestBody InputObject<ReqHisMzChargedVo> inputObject);

    /** 查询门诊待缴费记录明细。 */
    @PostMapping({"/HL_GetMZToBeChargedDetailList"})
    AjaxResult<List<RespHisMzChargedDetailVo>> getMZToBeChargedDetailList(@RequestBody InputObject<ReqHisMzChargedDetailVo> inputObject);

    @PostMapping({"/HL_GetMZYJDetailList"})
    AjaxResult<List<RespHisMzYjDetailVo>> getMZYJDetailList(@RequestBody InputObject<ReqHisMzYjDetailVo> inputObject);

    @PostMapping({"/HL_CheckOutSettlement"})
    AjaxResult checkOutSettlement(@RequestBody InputObject<ReqHisMzSettlementVo> inputObject);

    @PostMapping({"/HL_MIPreSettlement"})
    AjaxResult checkMIPreSettlement(@RequestBody InputObject<ReqHisMIPreSettlementVo> inputObject);

    @PostMapping({"/HL_GetZYPatientInfo"})
    AjaxResult<List<RespHisZyPatientVo>> getZYPatientInfo(@RequestBody InputObject<ReqHisZyPatientVo> inputObject);

    @PostMapping({"/HL_ZYPayment"})
    AjaxResult zyPayment(@RequestBody InputObject<ReqHisZyPaymentVo> inputObject);

    @PostMapping({"/HL_GetZYFeeInfosByFRegisterId"})
    AjaxResult<List<RespHisZyBillVo>> getZYFeeInfosByFRegisterId(@RequestBody InputObject<ReqHisZyBillVo> inputObject);

    @PostMapping({"/HL_SelfHospitalization"})
    AjaxResult selfHospitalization(@RequestBody InputObject<ReqHisAppointmentZyVo> inputObject);

    @PostMapping({"/HL_GetRisInfoResults"})
    AjaxResult<List<RespHisRisResultVo>> getRisInfoResults(@RequestBody InputObject<ReqHisRisResultVo> inputObject);

    @PostMapping({"/HL_GetRisDetail"})
    AjaxResult<RespHisRisDetailVo> getRisDetail(@RequestBody InputObject<ReqHisRisDetailVo> reqHisRisDetailVo);

    @PostMapping({"/HL_GetLisResultsInfos"})
    AjaxResult<List<RespHisSurveyVo>> getLisResultsInfos(@RequestBody InputObject<ReqHisSurveyVo> reqHisSurveyVo);

    @PostMapping({"/HL_GetLisInfos"})
    AjaxResult<List<RespHisSurveyDetailVo>> getLisInfos(@RequestBody InputObject<ReqHisSurveyDetailVo> reqHisSurveyDetailVo);

    @PostMapping({"/GetRegisterList"})
    AjaxResult<List<RespHisRegisterRecordVo>> getRegisterList(@RequestBody InputObject<ReqHisRegisterRecordVo> reqHisRegisterRecordVo);

    @PostMapping({"/GetPesRegList"})
    AjaxResult<List<RespHisExamReportVo>> getPesRegList(@RequestBody InputObject<ReqHisExamReportVo> inputObject);

    @PostMapping({"/GetPesReportList"})
    AjaxResult<RespHisExamReportPdfVo> getPesReportList(@RequestBody InputObject<ReqHisExamReportPdfVo> inputObject);

    @PostMapping({"/HS_GetHSTestType"})
    AjaxResult<List<RespHisTestTypeVo>> getHSTestType(@RequestBody ReqBaseTestVo reqBaseTestVo);

    @PostMapping({"/HSRegistToFeeOut"})
    AjaxResult<RespRegistToFeeOutVo> registToFeeOut(@RequestBody ReqBaseTestVo<ReqRegistToFeeOutVo> reqBaseTestVo);

    @PostMapping({"/HL_GetLisResultsInfosToHS"})
    AjaxResult<List<RespGetLisResultsInfosVo>> getTestLisResultsInfos(@RequestBody ReqBaseTestVo reqBaseTestVo);

    @GetMapping({"/GetCredentialTypes"})
    AjaxResult<List<CardTypeDto>> getCardTypeList();

    @PostMapping({"/HLGetDoctorPlan"})
    AjaxResult<List<DoctorRegisterPlan>> getDoctorPlan(@RequestBody InputObject<DoctorPlanDTO> dto);

    @PostMapping({"/HLGetDoctorSource"})
    AjaxResult<List<DoctorRegisterSource>> getDoctorPlanSource(@RequestBody InputObject<DoctorPlanDTO> dto);

    @PostMapping({"/HLCancelRegisterNew"})
    AjaxResult<List<DoctorRegisterSource>> cancelRegisterNew(@RequestBody InputObject<CancelHisRegDTO> dto);

    @PostMapping({"/HL_GetInvoiceList"})
    AjaxResult<List<RespHisInvoiceListVo>> getHLGetInvoiceList(@RequestBody InputObject<ReqHisInvoiceListVo> inputObject);

    @PostMapping({"/HL_GetInvoice"})
    AjaxResult<RespHisInvoiceVo> getHLGetInvoice(@RequestBody InputObject<Map<String, Object>> inputObjectWithMap);

    @PostMapping({"/GetPatientInfo"})
    AjaxResult<List<PatientInfoVo>> getPatientInfo(@RequestBody InputObject<ReqPatientInfoVo> inputObject);
}
