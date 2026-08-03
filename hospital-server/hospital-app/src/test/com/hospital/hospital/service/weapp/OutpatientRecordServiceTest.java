package com.hospital.server.service.weapp;

import cn.hutool.json.JSONUtil;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.model.PayRecord;
import com.hospital.server.vo.RespHisMIPreSettlementVo;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author huangguochao
 * @date 2023/1/10 09:19
 * @apiNote
 */
@Slf4j
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.MOCK)
class OutpatientRecordServiceTest {
    @Resource
    private OutpatientRecordService outpatientRecordService;

    /**
     * test 方法。
     */
//    @Test
//    public void test(){
//        outpatientRecordService.testPackage();
//    }

    /**
     * 解析数据。
     */
    @Test
    public void parseJson(){
        String json = "{\"code\":0,\"data\":\"{\\r\\n  \\\"deposit\\\": 0,\\r\\n  \\\"extData\\\": {\\r\\n    \\\"preSetl\\\": {\\r\\n      \\\"acct_mulaid_pay\\\": 0,\\r\\n      \\\"acct_pay\\\": 0,\\r\\n      \\\"act_pay_dedc\\\": 0,\\r\\n      \\\"age\\\": 31.0,\\r\\n      \\\"balc\\\": 0,\\r\\n      \\\"brdy\\\": \\\"1991-02-18\\\",\\r\\n      \\\"certno\\\": \\\"410482199102180553\\\",\\r\\n      \\\"clr_type\\\": \\\"11\\\",\\r\\n      \\\"clr_way\\\": \\\"1\\\",\\r\\n      \\\"cvlserv_flag\\\": \\\"0\\\",\\r\\n      \\\"cvlserv_pay\\\": 0,\\r\\n      \\\"fulamt_ownpay_amt\\\": 0.6,\\r\\n      \\\"fund_pay_sumamt\\\": 0,\\r\\n      \\\"gend\\\": \\\"1\\\",\\r\\n      \\\"hifdm_pay\\\": 0,\\r\\n      \\\"hifes_pay\\\": 0,\\r\\n      \\\"hifmi_pay\\\": 0,\\r\\n      \\\"hifob_pay\\\": 0,\\r\\n      \\\"hifp_pay\\\": 0,\\r\\n      \\\"hosp_part_amt\\\": 0,\\r\\n      \\\"inscp_scp_amt\\\": 0.0,\\r\\n      \\\"insutype\\\": \\\"310\\\",\\r\\n      \\\"maf_pay\\\": 0,\\r\\n      \\\"mdtrt_cert_type\\\": \\\"01\\\",\\r\\n      \\\"mdtrt_id\\\": \\\"20230106145059023865\\\",\\r\\n      \\\"med_type\\\": \\\"11\\\",\\r\\n      \\\"medfee_sumamt\\\": 0.6,\\r\\n      \\\"medins_setl_id\\\": \\\"H41048200254202301091814113010\\\",\\r\\n      \\\"naty\\\": \\\"01\\\",\\r\\n      \\\"oth_pay\\\": 0,\\r\\n      \\\"overlmt_selfpay\\\": 0,\\r\\n      \\\"pool_prop_selfpay\\\": 0.0,\\r\\n      \\\"preselfpay_amt\\\": 0,\\r\\n      \\\"psn_cash_pay\\\": 0.6,\\r\\n      \\\"psn_cert_type\\\": \\\"01\\\",\\r\\n      \\\"psn_name\\\": \\\"马舸帆\\\",\\r\\n      \\\"psn_no\\\": \\\"41000000000000000000039053\\\",\\r\\n      \\\"psn_part_amt\\\": 0.6,\\r\\n      \\\"psn_type\\\": \\\"11\\\"\\r\\n    }\\r\\n  },\\r\\n  \\\"feeSumamt\\\": 0.6,\\r\\n  \\\"fundPay\\\": 0.0,\\r\\n  \\\"ordStas\\\": \\\"1\\\",\\r\\n  \\\"othFeeAmt\\\": 0.0,\\r\\n  \\\"ownPayAmt\\\": 0.6,\\r\\n  \\\"payOrdId\\\": \\\"ORD410100202301091814090000595\\\",\\r\\n  \\\"psnAcctPay\\\": 0.0\\r\\n}\",\"msg\":\"成功\"}";
        AjaxResult<String> result = JSONUtil.toBean(json, AjaxResult.class);

        String data = result.getData();
        RespHisMIPreSettlementVo vo = JSONUtil.toBean(data, RespHisMIPreSettlementVo.class);
        log.info(JSONUtil.toJsonStr(vo));

        PayRecord payRecord = new PayRecord();

        payRecord.setFeeSumamt(vo.getFeeSumamt());
        payRecord.setFundPay(vo.getFundPay());
        payRecord.setPsnAcctPay(vo.getPsnAcctPay());
        payRecord.setDeposit(vo.getDeposit());

        log.info(JSONUtil.toJsonStr(payRecord));
    }

    /**
     * testPayment 方法。
     */
    @Test
    public void testPayment(){
        String userId = "160809";
        String registerId = "39ce957d-b010-480b-8995-ea6b43253265";
        Integer patientId = 244396;
        String feeFillDate = "2023-04-19 10:00:00";
        String ipAddress = "127.0.0.1";
        String deptName = "骨伤二科";
        String doctorName = "管理员";
        String typeId = "aliapp";
        String openid = "2088102976576782";
        Boolean isAliInsurancePay = true;
        String medialAuthId = "109";
        String uldLatlnt = "112.850857,34.16243";
        outpatientRecordService.testPayment(Integer.valueOf(userId), registerId, patientId, feeFillDate, ipAddress, deptName, doctorName, typeId, openid, isAliInsurancePay, medialAuthId, uldLatlnt);
    }
}
