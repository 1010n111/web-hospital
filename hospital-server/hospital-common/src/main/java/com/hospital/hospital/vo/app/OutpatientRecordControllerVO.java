package com.hospital.server.vo.app;

import com.github.binarywang.wxpay.bean.order.WxPayMpOrderResult;
import com.hospital.server.model.OutpatientRecord;
import com.hospital.server.model.PayRecord;
import lombok.Data;

import java.math.BigDecimal;

/**
 * 门诊缴费与支付结果 VO。
 */
public interface OutpatientRecordControllerVO {
    @Data
    /**
     * 门诊缴费响应，包含订单与支付参数，注意不要整段日志输出。
     */
    class PaymentRes {
        /** 支付记录。 */
        private PayRecord payRecord;
        /** 门诊记录。 */
        private OutpatientRecord outpatientRecord;
        /** 微信支付参数。 */
        private WxPayMpOrderResult wxPayMpOrderResult;
        /** 支付宝订单结果。 */
        private AlipayOrderResult alipayOrderResult;
        /** 小程序 AppId。 */
        private String appId;

    }

    @Data
    /**
     * 支付宝门诊订单结果。
     */
    class AlipayOrderResult {
        /** 交易号。 */
        private String tradeNo;
        /** 医院名称。 */
        private String hospitalName;
        /** 医保结算结果。 */
        private CommerceMedicalResult commerceMedicalResult;

    }

    @Data
    /**
     * 医保结算结果。
     */
    class CommerceMedicalResult {
        /** 医院名称。 */
        private String hospitalName;
        /** 订单字符串。 */
        private String orderStr;
        /** 费用合计。 */
        private BigDecimal feeSumamt;
        /** 自费金额。 */
        private BigDecimal ownPayAmt;
        /** 医保统筹金额。 */
        private BigDecimal commMedicalAmt;
        /** 个人账户支付。 */
        private BigDecimal psnAcctPay;
        /** 基金支付。 */
        private BigDecimal fundPay;
        /** 预缴金额。 */
        private BigDecimal deposit;

    }
}
