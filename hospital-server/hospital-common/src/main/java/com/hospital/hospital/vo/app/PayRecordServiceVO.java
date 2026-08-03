package com.hospital.server.vo.app;

import com.github.binarywang.wxpay.bean.order.WxPayMpOrderResult;
import com.hospital.server.model.PayRecord;
import lombok.Data;

/**
 * 支付记录创建结果 VO。
 */
public interface PayRecordServiceVO {
    @Data
    /**
     * 微信支付创建结果，注意不要整段日志输出。
     */
    class CreateWithWepayRes {
        /** 支付记录。 */
        private PayRecord pay;
        /** 微信下单参数。 */
        private WxPayMpOrderResult order;
        /** 小程序 AppId。 */
        private String appId;

        public CreateWithWepayRes(final PayRecord pay, final WxPayMpOrderResult order, final String appId) {
            this.pay = pay;
            this.order = order;
            this.appId = appId;
        }

        public CreateWithWepayRes() {
        }

        public static CreateWithWepayResBuilder builder() {
            return new CreateWithWepayResBuilder();
        }

        public static class CreateWithWepayResBuilder {
            private PayRecord pay;
            private WxPayMpOrderResult order;
            private String appId;

            CreateWithWepayResBuilder() {
            }

            public CreateWithWepayResBuilder pay(final PayRecord pay) {
                this.pay = pay;
                return this;
            }

            public CreateWithWepayResBuilder order(final WxPayMpOrderResult order) {
                this.order = order;
                return this;
            }

            public CreateWithWepayResBuilder appId(final String appId) {
                this.appId = appId;
                return this;
            }

            public CreateWithWepayRes build() {
                return new CreateWithWepayRes(this.pay, this.order, this.appId);
            }

            public String toString() {
                return "PayRecordServiceVO.CreateWithWepayRes.CreateWithWepayResBuilder(pay=" + this.pay + ", order=" + this.order + ", appId=" + this.appId + ")";
            }
        }

    }

    @Data
    /**
     * 支付宝支付创建结果，注意不要整段日志输出。
     */
    class CreateWithAlipayRes {
        /** 支付记录。 */
        private PayRecord pay;
        /** 交易号。 */
        private String tradeNo;
        /** 订单字符串。 */
        private String orderStr;

        public CreateWithAlipayRes(final PayRecord pay, final String tradeNo, final String orderStr) {
            this.pay = pay;
            this.tradeNo = tradeNo;
            this.orderStr = orderStr;
        }

        public CreateWithAlipayRes() {
        }

        public static CreateWithAlipayResBuilder builder() {
            return new CreateWithAlipayResBuilder();
        }

        public static class CreateWithAlipayResBuilder {
            private PayRecord pay;
            private String tradeNo;
            private String orderStr;

            CreateWithAlipayResBuilder() {
            }

            public CreateWithAlipayResBuilder pay(final PayRecord pay) {
                this.pay = pay;
                return this;
            }

            public CreateWithAlipayResBuilder tradeNo(final String tradeNo) {
                this.tradeNo = tradeNo;
                return this;
            }

            public CreateWithAlipayResBuilder orderStr(final String orderStr) {
                this.orderStr = orderStr;
                return this;
            }

            public CreateWithAlipayRes build() {
                return new CreateWithAlipayRes(this.pay, this.tradeNo, this.orderStr);
            }

            public String toString() {
                return "PayRecordServiceVO.CreateWithAlipayRes.CreateWithAlipayResBuilder(pay=" + this.pay + ", tradeNo=" + this.tradeNo + ", orderStr=" + this.orderStr + ")";
            }
        }

    }
}
