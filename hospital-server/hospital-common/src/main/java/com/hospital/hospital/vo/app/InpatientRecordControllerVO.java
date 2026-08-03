package com.hospital.server.vo.app;

import com.github.binarywang.wxpay.bean.order.WxPayMpOrderResult;
import com.hospital.server.model.InpatientInfo;
import com.hospital.server.model.InpatientRecord;
import com.hospital.server.model.PayRecord;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;

import java.math.BigDecimal;

/**
 * 住院记录、缴费与支付结果 VO。
 */
public interface InpatientRecordControllerVO {
    @Data
    /**
     * 住院缴费请求，包含患者与住院标识，注意不要整段日志输出。
     */
    class PaymentReq {
        /** 缴费金额。 */
        private BigDecimal amount;
        /** 患者 ID。 */
        private Integer patientId;
        /** 住院登记 ID。 */
        private String zyRegisterId;
        /** 住院号。 */
        private String admissionNum;

    }

    @Data
    /**
     * 住院缴费响应，包含订单与支付参数，注意不要整段日志输出。
     */
    class PaymentRes {
        /** 支付记录。 */
        private PayRecord payRecord;
        /** 微信支付参数。 */
        private WxPayMpOrderResult wxPayMpOrderResult;
        /** 住院记录。 */
        private InpatientRecord inpatientRecord;
        /** 支付宝订单结果。 */
        private AlipayOrderResult alipayOrderResult;
        /** 小程序 AppId。 */
        private String appId;

    }

    @Data
    /**
     * 支付宝订单结果。
     */
    class AlipayOrderResult {
        /** 交易号。 */
        private String tradeNo;

    }

    @Data
    @EqualsAndHashCode(callSuper = false)
    @ToString(callSuper = false)
    class ListItem extends InpatientInfo {
        /** 患者姓名。 */
        private String patientName;

    }
}
