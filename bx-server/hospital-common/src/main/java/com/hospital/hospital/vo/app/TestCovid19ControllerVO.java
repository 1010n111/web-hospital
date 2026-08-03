package com.hospital.server.vo.app;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.github.binarywang.wxpay.bean.order.WxPayMpOrderResult;
import com.hospital.server.model.PayRecord;
import lombok.Data;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;

/**
 * 核酸检测下单、支付与结果 VO。
 */
public interface TestCovid19ControllerVO {
    @Data
    /**
     * 核酸检测创建请求，注意不要整段日志输出。
     */
    class CreateReq {
        /** 患者 ID。 */
        private Integer patientId;

        @JsonProperty("FCalcFlag")
        private int fCalcFlag;

        @JsonProperty("FFeeItemID")
        private String fFeeItemID;

        @JsonProperty("FItemCheckTypeId")
        private int fItemCheckTypeId;

        @JsonProperty("FItemClassTypeId")
        private int fItemClassTypeId;

        @JsonProperty("FItemId")
        private String fItemId;

        @JsonProperty("FItemSampleTubeType")
        private int fItemSampleTubeType;

        @JsonProperty("FItemTypeID")
        private String fItemTypeID;

        @JsonProperty("FName")
        private String fName;

        @JsonProperty("FNumber")
        private String fNumber;

        @JsonProperty("FPrice")
        /** 单价。 */
        private BigDecimal fPrice;

        @JsonProperty("FUnit")
        private String fUnit;

        public BigDecimal getfPrice() {
            return this.fPrice.setScale(2, RoundingMode.HALF_UP);
        }
    }

    @Data
    /**
     * 核酸检测支付响应，注意不要整段日志输出。
     */
    class PaymentRes {
        /** 支付记录。 */
        private PayRecord payRecord;
        /** 微信支付参数。 */
        private WxPayMpOrderResult wxPayMpOrderResult;
        /** 小程序 AppId。 */
        private String appId;

    }

    @Data
    /**
     * 核酸订单响应。
     */
    class CovidOrderRes {
        /** 价格。 */
        private int price;

        @JsonProperty("FName")
        private String fName;
        /** 挂号门诊号。 */
        private String registerMZNo;
        /** 订单号。 */
        private String orderId;
        /** 状态。 */
        private String status;
        /** 支付方式。 */
        private String payWay;

    }

    @Data
    /**
     * 核酸订单条目。
     */
    class CovidOrderItemRes {
        /** 订单号。 */
        private String orderId;

        @JsonProperty("FName")
        private String fName;
        /** 采样时间。 */
        private String payTime;

    }

    @Data
    /**
     * 核酸检测类型。
     */
    class CovidTestTypeRes {

        @JsonProperty("FCalcFlag")
        private int fCalcFlag;

        @JsonProperty("FFeeItemID")
        private String fFeeItemID;

        @JsonProperty("FItemCheckTypeId")
        private int fItemCheckTypeId;

        @JsonProperty("FItemClassTypeId")
        private int fItemClassTypeId;

        @JsonProperty("FItemId")
        private String fItemId;

        @JsonProperty("FItemSampleTubeType")
        private int fItemSampleTubeType;

        @JsonProperty("FItemTypeID")
        private String fItemTypeID;

        @JsonProperty("FName")
        private String fName;

        @JsonProperty("FNumber")
        private String fNumber;

        @JsonProperty("FPrice")
        /** 单价。 */
        private BigDecimal fPrice;

        @JsonProperty("FUnit")
        private String fUnit;

        @JsonProperty("FValid")
        private Boolean fValid;

        public BigDecimal getfPrice() {
            return this.fPrice.setScale(2, RoundingMode.HALF_UP);
        }
    }

    @Data
    /**
     * 核酸检测结果条目，含姓名与证件信息，注意不要整段日志输出。
     */
    class CovidTestResultItem {
        /** 检验 ID。 */
        private Integer inspectId;
        /** 患者姓名。 */
        private String name;
        /** 证件号。 */
        private String cardNo;
        /** 检测时间。 */
        private String inspectTime;
        /** 报告时间。 */
        private String examTime;
        /** 机构名称。 */
        private String orgName;
        /** 明细列表。 */
        private List<CovidTestResultDetail> detailList;

    }

    @Data
    /**
     * 核酸检测结果明细。
     */
    class CovidTestResultDetail {
        /** 结果 ID。 */
        private String resultId;
        /** 报告 ID。 */
        private String reportId;
        /** 项目名称。 */
        private String itemName;
        /** 参考范围。 */
        private String refRange;
        /** 结果值。 */
        private String result;

    }
}
