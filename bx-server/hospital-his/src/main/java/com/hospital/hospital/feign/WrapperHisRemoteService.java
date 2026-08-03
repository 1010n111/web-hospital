package com.hospital.server.feign;

import cn.hutool.json.JSONUtil;
import com.alibaba.fastjson.JSONObject;
import com.alibaba.fastjson.TypeReference;
import com.alibaba.fastjson.parser.Feature;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.dto.CancelHisRegDTO;
import com.hospital.server.dto.CardTypeDto;
import com.hospital.server.dto.DoctorPlanDTO;
import com.hospital.server.exception.HisRemoteException;
import com.hospital.server.vo.*;
import com.hospital.server.vo.app.CardTypeVo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * HIS 远程接口包装服务，统一完成请求日志、响应摘要、异常转换和成功状态校验。
 */
@Service
public class WrapperHisRemoteService {
    private static final Logger log = LoggerFactory.getLogger(WrapperHisRemoteService.class);
    private static final String DB_NAME = "";
    @Autowired
    private HisRemoteService hisRemoteService;

    /**
     * HIS 接口统一返回 code=0 表示成功，其它情况直接转换为业务异常交由上层处理。
     */
    private void commonExceptionChek(AjaxResult result) {
        if (result == null || result.getCode() != 0) {
            throw new HisRemoteException("HIS请求错误! code=" + (result != null ? result.getCode() : null));
        }
    }

    private void logHisRequest(String operation) {
        log.info("请求 HIS {}", operation);
    }

    private void logHisRequest(String operation, Object params) {
        log.info("请求 HIS {}，params={}", operation, JSONUtil.toJsonStr(params));
    }


    private void logHisResponse(String operation, AjaxResult result) {
        log.info("返回 HIS {}，code={}，msg={} , dataCount={}", operation,
                result == null ? null : result.getCode(),
                result == null ? null : result.getMsg(),
                countData(result));
    }

    private int countData(AjaxResult result) {
        if (result == null || result.getData() == null) {
            return 0;
        }
        Object data = result.getData();
        if (data instanceof List) {
            return ((List) data).size();
        }
        return 1;
    }

    public List<RespHisDeptVo> getHLGetAllGroups() {
        try {
            logHisRequest("科室列表查询");
            AjaxResult<List<RespHisDeptVo>> result = this.hisRemoteService.getHLGetAllGroups();
            logHisResponse("科室列表查询", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 科室列表查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisDoctorVo> getHLGetAlluser() {
        try {
            logHisRequest("医生列表查询");
            AjaxResult<List<RespHisDoctorVo>> result = this.hisRemoteService.getHLGetAlluser();
            logHisResponse("医生列表查询", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 医生列表查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisDetpDoctorRelationVo> getHLGetGroupUserRelation() {
        try {
            logHisRequest("科室医生关系查询");
            AjaxResult<List<RespHisDetpDoctorRelationVo>> result = this.hisRemoteService.getHLGetGroupUserRelation();
            logHisResponse("科室医生关系查询", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 科室医生关系查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisRegTypesVo> getHisRegTypes() {
        try {
            logHisRequest("挂号类型查询");
            AjaxResult<List<RespHisRegTypesVo>> result = this.hisRemoteService.getHisRegTypes();
            logHisResponse("挂号类型查询", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 挂号类型查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public RespHisRegisterVo hisRegister(ReqHisRegisterVo reqHisRegisterVo) {
        try {
            logHisRequest("门诊挂号", reqHisRegisterVo);
            AjaxResult<RespHisRegisterVo> result = this.hisRemoteService.hisRegister(new InputObject<>(reqHisRegisterVo));
            logHisResponse("门诊挂号", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 门诊挂号请求异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public RespHisRegisterVo hisBookingRegister(ReqHisBookingRegisterVo reqHisBookingRegisterVo) {
        try {
            logHisRequest("门诊预约挂号", reqHisBookingRegisterVo);
            AjaxResult<RespHisRegisterVo> result = this.hisRemoteService.hisBookingRegister(new InputObject<>(reqHisBookingRegisterVo));
            logHisResponse("门诊预约挂号", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 门诊预约挂号请求异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public void cancelHisRegister(ReqHisCancelRegisterVo reqHisCancelRegisterVo) {
        try {
            logHisRequest("取消挂号", reqHisCancelRegisterVo);
            AjaxResult<RespHisRegisterVo> result = this.hisRemoteService.cancelHisRegister(new InputObject<>(reqHisCancelRegisterVo));
            logHisResponse("取消挂号", result);
            commonExceptionChek(result);
        } catch (Exception ex) {
            log.error("HIS 取消挂号请求异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public void cancelHisBookingRegister(ReqHisCancelRegisterVo reqHisCancelRegisterVo) {
        try {
            logHisRequest("取消预约挂号", reqHisCancelRegisterVo);
            AjaxResult<RespHisRegisterVo> result = this.hisRemoteService.cancelBookingRegistration(new InputObject<>(reqHisCancelRegisterVo));
            logHisResponse("取消预约挂号", result);
            commonExceptionChek(result);
        } catch (Exception ex) {
            log.error("HIS 取消预约挂号请求异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisMzChargedVo> getMZToBeChargedList(ReqHisMzChargedVo reqHisMzChargedVo) {
        try {
            logHisRequest("门诊代缴费记录查询", reqHisMzChargedVo);
            AjaxResult<List<RespHisMzChargedVo>> result = this.hisRemoteService.getMZToBeChargedList(new InputObject<>(reqHisMzChargedVo));
            logHisResponse("门诊代缴费记录查询", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 门诊代缴费记录查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisMzChargedVo> getMZToBeChargedListTest(ReqHisMzChargedVo reqHisMzChargedVo) {
        try {
            AjaxResult<List<RespHisMzChargedVo>> result = JSONObject.parseObject(" {\"code\":0,\"data\":[{\"deptName\":\"信息科\",\"doctorName\":\"管理员\",\"feeBillDate\":\"2020-09-19 16:16:15\",\"payStatus\":\"待缴费\",\"registerId\":\"0120f693-02ea-44e3-a157-9b6ab9f26572\",\"totalAmt\":0E-8},{\"deptName\":\"脑病一科\",\"doctorName\":\"程远明\",\"feeBillDate\":\"2020-08-27 18:19:07\",\"payStatus\":\"待缴费\",\"registerId\":\"03567cdd-7577-4561-a0d2-8e5c1d72f4bc\",\"totalAmt\":0E-8},{\"deptName\":\"肿瘤科\",\"doctorName\":\"闫振华\",\"feeBillDate\":\"2024-05-31 17:06:24\",\"payStatus\":\"待缴费\",\"registerId\":\"19644341-6325-480e-8e2c-a61908b085df\",\"totalAmt\":11.62000000},{\"deptName\":\"心病二科\",\"doctorName\":\"张岩\",\"feeBillDate\":\"2023-07-07 16:00:00\",\"payStatus\":\"待缴费\",\"registerId\":\"19d2f146-ef23-4985-980b-0c6073d7919b\",\"totalAmt\":59.34000000},{\"deptName\":\"内科\",\"doctorName\":\"管理员\",\"feeBillDate\":\"2022-09-27 15:37:29\",\"payStatus\":\"待缴费\",\"registerId\":\"23e4203e-cade-43f0-8151-d40a0530e89e\",\"totalAmt\":11.00000000},{\"deptName\":\"外科\",\"doctorName\":\"王朝阳\",\"feeBillDate\":\"2020-09-24 10:43:52\",\"payStatus\":\"待缴费\",\"registerId\":\"258d94b3-d9ac-4b8c-853e-665865d7d22e\",\"totalAmt\":0E-8},{\"deptName\":\"脑病科\",\"doctorName\":\"张航\",\"feeBillDate\":\"2024-06-19 16:00:00\",\"payStatus\":\"待缴费\",\"registerId\":\"2bc85f1e-0472-472d-8779-f6654df523f8\",\"totalAmt\":6.00000000},{\"deptName\":\"内科\",\"doctorName\":\"管理员\",\"feeBillDate\":\"2021-04-22 15:13:57\",\"payStatus\":\"待缴费\",\"registerId\":\"48414f98-bda9-4897-b89b-372e649fb9c8\",\"totalAmt\":498.80000000},{\"deptName\":\"信息科\",\"doctorName\":\"管理员\",\"feeBillDate\":\"2021-04-22 15:13:57\",\"payStatus\":\"待缴费\",\"registerId\":\"48414f98-bda9-4897-b89b-372e649fb9c8\",\"totalAmt\":0E-8},{\"deptName\":\"脑病三科\",\"doctorName\":\"罗新\",\"feeBillDate\":\"2022-12-08 08:39:24\",\"payStatus\":\"待缴费\",\"registerId\":\"4cbd9f79-a38f-4564-8c80-20c3fe99e1d6\",\"totalAmt\":0E-8},{\"deptName\":\"信息科\",\"doctorName\":\"刘宇鹏\",\"feeBillDate\":\"2020-08-27 18:12:35\",\"payStatus\":\"待缴费\",\"registerId\":\"5002aad9-028c-4d40-a503-9572cc94d17a\",\"totalAmt\":0E-8},{\"deptName\":\"肿瘤科\",\"doctorName\":\"赵亚玲\",\"feeBillDate\":\"2020-09-18 00:10:16\",\"payStatus\":\"待缴费\",\"registerId\":\"5daae9a4-9fc8-475b-af30-b146bbbaf2c9\",\"totalAmt\":0E-8},{\"deptName\":\"院外采样站\",\"doctorName\":\"邵琳琳\",\"feeBillDate\":\"2022-01-20 09:48:40\",\"payStatus\":\"待缴费\",\"registerId\":\"85ff4762-7b32-425c-8887-8f4db69b9862\",\"totalAmt\":10.00000000},{\"deptName\":\"骨伤二科\",\"doctorName\":\"邵琳琳2\",\"feeBillDate\":\"2023-01-05 11:00:00\",\"payStatus\":\"待缴费\",\"registerId\":\"961ea840-256d-4f40-a91c-fa6c9a3d709c\",\"totalAmt\":0.20000000},{\"deptName\":\"骨伤二科\",\"doctorName\":\"邵琳琳2\",\"feeBillDate\":\"2022-12-30 17:00:00\",\"payStatus\":\"待缴费\",\"registerId\":\"a3c6a6a5-9a7f-492b-9c66-93d2e3776bc9\",\"totalAmt\":0.25000000},{\"deptName\":\"内科\",\"doctorName\":\"管理员\",\"feeBillDate\":\"2022-11-30 16:07:54\",\"payStatus\":\"待缴费\",\"registerId\":\"bdf68cf4-3135-4f59-b97f-ebffd8aca56d\",\"totalAmt\":11.00000000},{\"deptName\":\"信息科\",\"doctorName\":\"刘宇鹏\",\"feeBillDate\":\"2020-10-12 15:57:36\",\"payStatus\":\"待缴费\",\"registerId\":\"c13f02ef-5588-4f04-aa6f-99e7f83f99e2\",\"totalAmt\":0E-8},{\"deptName\":\"心病三科\",\"doctorName\":\"高廷国\",\"feeBillDate\":\"2021-01-12 08:35:01\",\"payStatus\":\"待缴费\",\"registerId\":\"cd044024-67ac-4122-859c-f3c4e8d5bdf7\",\"totalAmt\":0E-8},{\"deptName\":\"急诊科\",\"doctorName\":\"管理员\",\"feeBillDate\":\"2021-05-26 14:30:00\",\"payStatus\":\"待缴费\",\"registerId\":\"cd16be94-a12c-4cfc-801c-9e1a2d7cdd40\",\"totalAmt\":5.00000000},{\"deptName\":\"信息科\",\"doctorName\":\"管理员\",\"feeBillDate\":\"2020-09-18 11:30:26\",\"payStatus\":\"待缴费\",\"registerId\":\"de98eb0e-beef-46dd-887c-805be2dfd0d9\",\"totalAmt\":0E-8},{\"deptName\":\"心病二科\",\"doctorName\":\"张民昌\",\"feeBillDate\":\"2022-07-14 11:00:00\",\"payStatus\":\"待缴费\",\"registerId\":\"e10a5f39-7f4e-4df8-aedc-88cdfccaff1e\",\"totalAmt\":85.00000000},{\"deptName\":\"骨伤二科\",\"doctorName\":\"邵琳琳2\",\"feeBillDate\":\"2023-01-01 16:00:00\",\"payStatus\":\"待缴费\",\"registerId\":\"e17bf5cc-dbaf-4836-aad9-7a018aa292a4\",\"totalAmt\":0.25000000},{\"deptName\":\"脑病科\",\"doctorName\":\"刘志宏\",\"feeBillDate\":\"2021-01-12 14:25:02\",\"payStatus\":\"待缴费\",\"registerId\":\"e9d594f8-45de-4b12-89d7-eec8a064bf9f\",\"totalAmt\":0E-8},{\"deptName\":\"肿瘤科\",\"doctorName\":\"杨社平\",\"feeBillDate\":\"2020-12-28 10:01:50\",\"payStatus\":\"待缴费\",\"registerId\":\"f356ff99-7037-42ff-adea-c2aff39ac88f\",\"totalAmt\":0E-8},{\"deptName\":\"信息科\",\"doctorName\":\"管理员\",\"feeBillDate\":\"2020-09-08 15:47:30\",\"payStatus\":\"待缴费\",\"registerId\":\"f005876b-64c7-4716-bd59-d844f39f4dbf\",\"totalAmt\":0E-8},{\"deptName\":\"口腔二科\",\"doctorName\":\"马晓燕\",\"feeBillDate\":\"2022-07-09 08:00:00\",\"payStatus\":\"待缴费\",\"registerId\":\"ff394354-5a7c-4312-9b30-8bb1afe91e27\",\"totalAmt\":5.00000000}],\"msg\":\"成功\"}", new TypeReference<AjaxResult<List<RespHisMzChargedVo>>>() { // from class: com.hospital.server.feign.WrapperHisRemoteService.1
            }, new Feature[0]);
            logHisResponse("门诊代缴费记录测试数据查询", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 门诊代缴费记录测试数据解析异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisMzChargedDetailVo> getMZToBeChargedDetailList(ReqHisMzChargedDetailVo reqHisMzChargedDetailVo) {
        try {
            logHisRequest("门诊代缴费记录明细查询", reqHisMzChargedDetailVo);
            AjaxResult<List<RespHisMzChargedDetailVo>> result = this.hisRemoteService.getMZToBeChargedDetailList(new InputObject<>(reqHisMzChargedDetailVo));
            logHisResponse("门诊代缴费记录明细查询", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 门诊代缴费记录明细查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisMzChargedDetailVo> getMZToBeChargedDetailListTest(ReqHisMzChargedDetailVo reqHisMzChargedDetailVo) {
        try {
            AjaxResult<List<RespHisMzChargedDetailVo>> result = JSONObject.parseObject("{\n\t\"code\": 0,\n\t\"data\": [\n\t\t{\n\"           billNo\": \"006380469\",\n\t\t\t\"billTime\": \"2024-06-20 15:41:46\",\n\t\t\t\"children\": [\n\t\t\t\t{\n\t\t\t\t\t\"feeBillId\": \"5a315d37-2222-4fcb-b8a1-8204adb8d570\",\n\t\t\t\t\t\"itemId\": \"8c6c7b82-f3cc-4d43-bccc-2591ea662ab3\",\n\t\t\t\t\t\"itemName\": \"测试\",\n\t\t\t\t\t\"itemNum\": 1,\n\t\t\t\t\t\"itemPrice\": 0.1,\n\t\t\t\t\t\"itemSpec\": \"\",\n\t\t\t\t\t\"itemTotalFee\": 0.1,\n\t\t\t\t\t\"itemType\": \"治疗费\",\n\t\t\t\t\t\"itemUnit\": \"次\"\n\t\t\t\t}\n\t\t\t],\n\t\t\t\"famt\": 0.1,\n\t\t\t\"feeBillId\": \"5a315d37-2222-4fcb-b8a1-8204adb8d570\",\n\t\t\t\"itemTypeCode\": 56,\n\t\t\t\"itemTypeName\": \"其它费用\",\n\t\t\t\"registerId\": \"f005876b-64c7-4716-bd59-d844f39f4dbf\"\n\t\t},\n{\t\t\t\"billNo\": \"006380469\",\n\t\t\t\"billTime\": \"2024-06-20 15:41:46\",\n\t\t\t\"children\": [\n\t\t\t\t{\n\t\t\t\t\t\"feeBillId\": \"5a315d37-d47d-4fcb-b8a1-8204adb8d570\",\n\t\t\t\t\t\"itemId\": \"8c6c7b82-f3cc-4d43-bccc-2591ea662ab3\",\n\t\t\t\t\t\"itemName\": \"皮下、皮内、肌肉注射\",\n\t\t\t\t\t\"itemNum\": 1,\n\t\t\t\t\t\"itemPrice\": 4,\n\t\t\t\t\t\"itemSpec\": \"\",\n\t\t\t\t\t\"itemTotalFee\": 4,\n\t\t\t\t\t\"itemType\": \"治疗费\",\n\t\t\t\t\t\"itemUnit\": \"次\"\n\t\t\t\t}\n\t\t\t],\n\t\t\t\"famt\": 4,\n\t\t\t\"feeBillId\": \"5a315d37-d47d-4fcb-b8a1-8204adb8d570\",\n\t\t\t\"itemTypeCode\": 56,\n\t\t\t\"itemTypeName\": \"其它费用\",\n\t\t\t\"registerId\": \"f005876b-64c7-4716-bd59-d844f39f4dbf\"\n\t\t},\n\t\t{\n\t\t\t\"billNo\": \"006380492\",\n\t\t\t\"billTime\": \"2024-06-20 15:46:19\",\n\t\t\t\"children\": [\n\t\t\t\t{\n\t\t\t\t\t\"feeBillId\": \"3a45200e-0f0d-4449-b31e-dd389ff44936\",\n\t\t\t\t\t\"itemId\": \"798c62f9-1ebf-4165-b664-63b3ed4d5db0\",\n\t\t\t\t\t\"itemName\": \"胸、腹水常规检查\",\n\t\t\t\t\t\"itemNum\": 1,\n\t\t\t\t\t\"itemPrice\": 6,\n\t\t\t\t\t\"itemSpec\": \"\",\n\t\t\t\t\t\"itemTotalFee\": 6,\n\t\t\t\t\t\"itemType\": \"化验费\",\n\t\t\t\t\t\"itemUnit\": \"次\"\n\t\t\t\t}\n\t\t\t],\n\t\t\t\"famt\": 6,\n\t\t\t\"feeBillId\": \"3a45200e-0f0d-4449-b31e-dd389ff44936\",\n\t\t\t\"itemTypeCode\": 52,\n\t\t\t\"itemTypeName\": \"检验费用\",\n\t\t\t\"registerId\": \"f005876b-64c7-4716-bd59-d844f39f4dbf\"\n\t\t}\n\t],\n\t\"msg\": \"成功\"\n}", new TypeReference<AjaxResult<List<RespHisMzChargedDetailVo>>>() { // from class: com.hospital.server.feign.WrapperHisRemoteService.2
            }, new Feature[0]);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 门诊代缴费记录明细测试数据解析异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisMzYjDetailVo> getMZYJDetailList(ReqHisMzYjDetailVo hisMzYjDetailVo) {
        try {
            logHisRequest("门诊已缴费记录明细查询", hisMzYjDetailVo);
            AjaxResult<List<RespHisMzYjDetailVo>> result = this.hisRemoteService.getMZYJDetailList(new InputObject<>(hisMzYjDetailVo));
            logHisResponse("门诊已缴费记录明细查询", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 门诊已缴费记录明细查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public void checkOutSettlement(ReqHisMzSettlementVo reqHisMzSettlementVo) {
        try {
            logHisRequest("门诊结算", reqHisMzSettlementVo);
            AjaxResult<RespHisRegisterVo> result = this.hisRemoteService.checkOutSettlement(new InputObject<>(reqHisMzSettlementVo));
            logHisResponse("门诊结算", result);
            commonExceptionChek(result);
        } catch (Exception ex) {
            log.error("门诊结算接口异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public RespHisMIPreSettlementVo checkMIPreSettlement(ReqHisMIPreSettlementVo reqHisMIPreSettlementVo) {
        try {
            logHisRequest("医保结算", reqHisMIPreSettlementVo);
            AjaxResult<String> result = this.hisRemoteService.checkMIPreSettlement(new InputObject<>(reqHisMIPreSettlementVo));
            logHisResponse("医保结算", result);
            commonExceptionChek(result);
            String resultJson = result.getData();
            RespHisMIPreSettlementVo vo = JSONUtil.toBean(resultJson, RespHisMIPreSettlementVo.class);
            return vo;
        } catch (Exception ex) {
            log.error("HIS 医保结算接口异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisZyPatientVo> getZYPatientInfo(ReqHisZyPatientVo zyPatientVo) {
        try {
            logHisRequest("获取住院患者信息", zyPatientVo);
            AjaxResult<List<RespHisZyPatientVo>> result = this.hisRemoteService.getZYPatientInfo(new InputObject<>(zyPatientVo));
            logHisResponse("获取住院患者信息", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 住院患者信息查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public void zyPayment(ReqHisZyPaymentVo reqHisZyPaymentVo) {
        try {
            logHisRequest("住院预交金补缴", reqHisZyPaymentVo);
            AjaxResult result = this.hisRemoteService.zyPayment(new InputObject<>(reqHisZyPaymentVo));
            logHisResponse("住院预交金补缴", result);
            commonExceptionChek(result);
        } catch (Exception ex) {
            log.error("HIS 住院预交金补缴异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisZyBillVo> getZYFeeInfosByFRegisterId(ReqHisZyBillVo reqHisZyBillVo) {
        try {
            logHisRequest("获取住院日清单", reqHisZyBillVo);
            AjaxResult<List<RespHisZyBillVo>> result = this.hisRemoteService.getZYFeeInfosByFRegisterId(new InputObject<>(reqHisZyBillVo));
            logHisResponse("获取住院日清单", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 住院日清单查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public void selfHospitalization(ReqHisAppointmentZyVo reqHisAppointmentZyVo) {
        try {
            logHisRequest("预约住院", reqHisAppointmentZyVo);
            AjaxResult result = this.hisRemoteService.selfHospitalization(new InputObject<>(reqHisAppointmentZyVo));
            logHisResponse("预约住院", result);
            commonExceptionChek(result);
        } catch (Exception ex) {
            log.error("HIS 预约住院异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisRisResultVo> getRisInfoResults(ReqHisRisResultVo reqHisRisResultVo) {
        try {
            logHisRequest("获取检查结果列表", reqHisRisResultVo);
            AjaxResult<List<RespHisRisResultVo>> result = this.hisRemoteService.getRisInfoResults(new InputObject<>(reqHisRisResultVo));
            logHisResponse("获取检查结果列表", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 检查结果列表查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public RespHisRisDetailVo getRisDetail(ReqHisRisDetailVo reqHisRisDetailVo) {
        try {
            logHisRequest("获取检查报告", reqHisRisDetailVo);
            AjaxResult<RespHisRisDetailVo> result = this.hisRemoteService.getRisDetail(new InputObject<>(reqHisRisDetailVo));
            logHisResponse("获取检查报告", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 检查报告查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisSurveyVo> getLisResultsInfos(ReqHisSurveyVo reqHisSurveyVo) {
        try {
            logHisRequest("检验结果列表查询", reqHisSurveyVo);
            AjaxResult<List<RespHisSurveyVo>> result = this.hisRemoteService.getLisResultsInfos(new InputObject<>(reqHisSurveyVo));
            logHisResponse("检验结果列表查询", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("检验结果列表查询", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisSurveyDetailVo> getLisInfos(ReqHisSurveyDetailVo reqHisSurveyDetailVo) {
        try {
            logHisRequest("获取检验详情", reqHisSurveyDetailVo);
            AjaxResult<List<RespHisSurveyDetailVo>> result = this.hisRemoteService.getLisInfos(new InputObject<>(reqHisSurveyDetailVo));
            logHisResponse("获取检验详情", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 检验详情查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisRegisterRecordVo> getRegisterList(ReqHisRegisterRecordVo reqHisRegisterRecordVo) {
        try {
            logHisRequest("查询门诊挂号记录", reqHisRegisterRecordVo);
            AjaxResult<List<RespHisRegisterRecordVo>> result = this.hisRemoteService.getRegisterList(new InputObject<>(reqHisRegisterRecordVo));
            logHisResponse("查询门诊挂号记录", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 门诊挂号记录查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisExamReportVo> getPesRegList(ReqHisExamReportVo vo) {
        try {
            logHisRequest("查询体检报表记录", vo);
            AjaxResult<List<RespHisExamReportVo>> result = this.hisRemoteService.getPesRegList(new InputObject<>(vo));
            logHisResponse("查询体检报表记录", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 体检报表记录查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public RespHisExamReportPdfVo getPesReportPdf(ReqHisExamReportPdfVo vo) {
        try {
            logHisRequest("查询体检报表 PDF", vo);
            AjaxResult<RespHisExamReportPdfVo> result = this.hisRemoteService.getPesReportList(new InputObject<>(vo));
            logHisResponse("查询体检报表 PDF", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 体检报表 PDF 查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespHisTestTypeVo> getHSTestType() {
        try {
            ReqBaseTestVo vo = new ReqBaseTestVo();
            vo.setData("");
            logHisRequest("获取核酸检测类型", vo);
            AjaxResult<List<RespHisTestTypeVo>> result = this.hisRemoteService.getHSTestType(vo);
            logHisResponse("获取核酸检测类型", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 核酸检测类型查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public RespRegistToFeeOutVo registToFeeOut(ReqRegistToFeeOutVo vo) {
        try {
            HashMap map = new HashMap();
            map.put("regFee", vo.getRegFee());
            map.put("FItemId", vo.getFItemId());
            map.put("FFeeItemId", vo.getFFeeItemId());
            map.put("OrderId", vo.getOrderId());
            map.put("payModel", vo.getPayModel());
            map.put("FICNo", vo.getFICNo());
            map.put("name", vo.getName());
            map.put("sex", vo.getSex());
            map.put("mobile", vo.getMobile());
            map.put("address", vo.getAddress());
            ReqBaseTestVo<ReqRegistToFeeOutVo> reqBaseTestVo = new ReqBaseTestVo<>();
            reqBaseTestVo.setDb("");
            reqBaseTestVo.setData(map);
            logHisRequest("核酸挂号到结账", reqBaseTestVo);
            AjaxResult<RespRegistToFeeOutVo> result = this.hisRemoteService.registToFeeOut(reqBaseTestVo);
            logHisResponse("核酸挂号到结账", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 核酸挂号到结账异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<RespGetLisResultsInfosVo> getTestLisResultsInfos(ReqGetLisResultsInfosVo vo) {
        try {
            logHisRequest("获取核酸检验结果信息", vo);
            AjaxResult<List<RespGetLisResultsInfosVo>> result = this.hisRemoteService.getTestLisResultsInfos(new ReqBaseTestVo(vo));
            logHisResponse("获取核酸检验结果信息", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("HIS 核酸检验结果查询异常", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<CardTypeVo> getCardTypeList() {
        try {
            log.info("请求 HIS 证件类型");
            AjaxResult<List<CardTypeDto>> result = this.hisRemoteService.getCardTypeList();
            logHisResponse("证件类型", result);
            List<CardTypeVo> cardTypeVoList = new ArrayList<>();
            if (result.getData() != null && result.getData().size() > 0) {
                result.getData().forEach(item -> {
                    CardTypeVo cardTypeVo = new CardTypeVo(item.getId(), item.getName());
                    cardTypeVoList.add(cardTypeVo);
                });
            }
            return cardTypeVoList;
        } catch (Exception ex) {
            log.error("获取his证件类型异常！", ex);
            return null;
        }
    }

    public List<RespHisInvoiceListVo> getHLGetInvoiceList(ReqHisInvoiceListVo reqHisInvoiceListVo) {
        try {
            InputObject<ReqHisInvoiceListVo> inputObject = new InputObject<>(reqHisInvoiceListVo);
            logHisRequest("获取电子发票列表", inputObject);
            AjaxResult<List<RespHisInvoiceListVo>> result = this.hisRemoteService.getHLGetInvoiceList(inputObject);
            logHisResponse("获取电子发票列表", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("获取电子发票列表失败", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public RespHisInvoiceVo getHLGetInvoice(ReqHisInvoiceVo reqHisInvoiceVo) {
        try {
            Map<String, Object> dataMap = new HashMap<>();
            if (reqHisInvoiceVo.getCheckoutId() != null) {
                dataMap.put("CheckoutId", reqHisInvoiceVo.getCheckoutId());
            }
            InputObject<Map<String, Object>> inputObjectWithMap = new InputObject<>(dataMap);
            logHisRequest("获取电子发票详情", inputObjectWithMap);
            AjaxResult<RespHisInvoiceVo> result = this.hisRemoteService.getHLGetInvoice(inputObjectWithMap);
            logHisResponse("获取电子发票详情", result);
            commonExceptionChek(result);
            return result.getData();
        } catch (Exception ex) {
            log.error("获取电子发票详情失败", ex);
            throw new HisRemoteException(ex.getMessage());
        }
    }

    public List<DoctorRegisterPlan> getDoctorPlan(DoctorPlanDTO dto) {
        try {
            logHisRequest("查询医生排班信息", dto);
            AjaxResult<List<DoctorRegisterPlan>> result = this.hisRemoteService.getDoctorPlan(new InputObject<>(dto));
            logHisResponse("查询医生排班信息", result);
            return result.getData();
        } catch (Exception ex) {
            log.error("查询医生排班信息异常！", ex);
            return null;
        }
    }

    public List<DoctorRegisterSource> getDoctorPlanSource(DoctorPlanDTO dto) {
        try {
            logHisRequest("查询医生号源信息", dto);
            AjaxResult<List<DoctorRegisterSource>> result = this.hisRemoteService.getDoctorPlanSource(new InputObject<>(dto));
            logHisResponse("查询医生号源信息", result);
            return result.getData();
        } catch (Exception ex) {
            log.error("查询指定医生某一天具体的号源信息异常！", ex);
            return null;
        }
    }

    public List<DoctorRegisterSource> cancelRegisterNew(CancelHisRegDTO dto) {
        try {
            logHisRequest("取消挂号新接口", dto);
            AjaxResult<List<DoctorRegisterSource>> result = this.hisRemoteService.cancelRegisterNew(new InputObject<>(dto));
            logHisResponse("取消挂号新接口", result);
            return result.getData();
        } catch (Exception ex) {
            log.error("查询指定医生某一天具体的号源信息异常！", ex);
            return null;
        }
    }

    public List<PatientInfoVo> getPatientInfo(ReqPatientInfoVo dto) {
        try {
            logHisRequest("获取患者信息", dto);
            AjaxResult<List<PatientInfoVo>> result = this.hisRemoteService.getPatientInfo(new InputObject<>(dto));
            logHisResponse("获取患者信息", result);
            return result.getData();
        } catch (Exception ex) {
            log.error("查询患者信息异常！", ex);
            return null;
        }
    }
}
