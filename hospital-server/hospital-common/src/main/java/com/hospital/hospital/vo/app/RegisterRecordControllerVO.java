package com.hospital.server.vo.app;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.github.binarywang.wxpay.bean.order.WxPayMpOrderResult;
import com.hospital.server.model.*;
import io.gitee.chemors.secure.ext.annotations.DesensitizationProp;
import io.gitee.chemors.secure.ext.enums.SensitiveTypeEnum;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 挂号记录、预约与支付相关 VO。
 */
public interface RegisterRecordControllerVO {
    @Data
    @EqualsAndHashCode(callSuper = false)
    @ToString(callSuper = false)
    /**
     * 挂号详情响应，含患者脱敏信息，注意不要整段日志输出。
     */
    class DetailRes extends RegisterRecord {

        /** 医生头像。 */
        public String doctorAvatar;
        /** 患者姓名，属于敏感信息。 */
        @DesensitizationProp(SensitiveTypeEnum.CHINESE_NAME)
        private String patientName;
        /** 患者手机号，属于敏感信息。 */
        @DesensitizationProp(value = SensitiveTypeEnum.MOBILE_PHONE, preLength = 3, sufLength = 2)
        private String patientMobile;

        @Override // com.hospital.server.model.RegisterRecord
        @JsonFormat(pattern = "yyyy-MM-dd")
        public Date getVisitDate() {
            return super.getVisitDate();
        }

        @Override // com.hospital.server.model.RegisterRecord
        @JsonFormat(pattern = "HH:mm")
        public Date getBeginTime() {
            return super.getBeginTime();
        }

        @Override // com.hospital.server.model.RegisterRecord
        @JsonFormat(pattern = "HH:mm")
        public Date getEndTime() {
            return super.getEndTime();
        }

    }

    @Data
    @EqualsAndHashCode(callSuper = false)
    @ToString(callSuper = false)
    /**
     * 挂号列表项，含患者脱敏信息，注意不要整段日志输出。
     */
    class ListItem extends RegisterRecord {

        /** 患者姓名，属于敏感信息。 */
        @DesensitizationProp(value = SensitiveTypeEnum.CHINESE_NAME, sufLength = 1)
        private String patientName;

        /** 患者手机号，属于敏感信息。 */
        @DesensitizationProp(value = SensitiveTypeEnum.MOBILE_PHONE, preLength = 3, sufLength = 2)
        private String patientMobile;

        @Override // com.hospital.server.model.RegisterRecord
        @JsonFormat(pattern = "yyyy-MM-dd")
        public Date getVisitDate() {
            return super.getVisitDate();
        }

        @Override // com.hospital.server.model.RegisterRecord
        @JsonFormat(pattern = "HH:mm")
        public Date getBeginTime() {
            return super.getBeginTime();
        }

        @Override // com.hospital.server.model.RegisterRecord
        @JsonFormat(pattern = "HH:mm")
        public Date getEndTime() {
            return super.getEndTime();
        }
    }

    @Data
    /**
     * 挂号创建请求，注意不要整段日志输出。
     */
    class CreateReq {
        /** 排班明细 ID。 */
        private Integer scheduleDetailId;
        /** 患者 ID。 */
        private Integer patientId;
        /** 是否走医保支付。 */
        private Boolean isAliInsurancePay;
        /** 医疗授权 ID。 */
        private String medialAuthId;

    }

    @Data
    /**
     * 预约挂号创建请求。
     */
    class CreateBookingReq {
        /** 排班明细 ID。 */
        private Integer scheduleDetailId;
        /** 患者 ID。 */
        private Integer patientId;
        /** 预约类型。 */
        private Integer bookingType;

    }

    @Data
    /**
     * 挂号创建响应，含支付参数，注意不要整段日志输出。
     */
    class CreateRes {
        /** 是否需要支付。 */
        private boolean requirePayment;
        /** 挂号记录。 */
        private RegisterRecord registerRecord;
        /** 支付记录。 */
        private PayRecord payRecord;
        /** 微信支付参数。 */
        private WxPayMpOrderResult wxPayMpOrderResult;
        /** 支付宝订单结果。 */
        private AlipayOrderResult alipayOrderResult;
        /** 小程序 AppId。 */
        private String appId;

    }

    @Data
    /**
     * 支付宝挂号订单结果。
     */
    class AlipayOrderResult {
        /** 交易号。 */
        private String tradeNo;
        /** 医保结算结果。 */
        private CommerceMedicalResult commerceMedicalResult;

    }

    @Data
    /**
     * 补缴响应，含支付参数，注意不要整段日志输出。
     */
    class RepayRes {
        /** 支付记录。 */
        private PayRecord payRecord;
        /** 微信支付参数。 */
        private WxPayMpOrderResult wxPayMpOrderResult;
        /** 支付宝订单结果。 */
        private AlipayOrderResult alipayOrderResult;
        /** 小程序 AppId。 */
        private String appId;

    }

    @Data
    /**
     * 挂号预览响应，包含患者、排班和医生信息。
     */
    class PreRes {
        /** 患者信息。 */
        private PatientVo patient;
        /** 排班信息。 */
        private ScheduleInfo scheduleInfo;
        /** 排班明细。 */
        private ScheduleDetail scheduleDetail;
        /** 医生信息。 */
        private Doctor doctor;

        public PreRes(final PatientVo patient, final ScheduleInfo scheduleInfo, final ScheduleDetail scheduleDetail, final Doctor doctor) {
            this.patient = patient;
            this.scheduleInfo = scheduleInfo;
            this.scheduleDetail = scheduleDetail;
            this.doctor = doctor;
        }

        public PreRes() {
        }

        public static PreResBuilder builder() {
            return new PreResBuilder();
        }

        public static class PreResBuilder {
            private PatientVo patient;
            private ScheduleInfo scheduleInfo;
            private ScheduleDetail scheduleDetail;
            private Doctor doctor;

            PreResBuilder() {
            }

            public PreResBuilder patient(final PatientVo patient) {
                this.patient = patient;
                return this;
            }

            public PreResBuilder scheduleInfo(final ScheduleInfo scheduleInfo) {
                this.scheduleInfo = scheduleInfo;
                return this;
            }

            public PreResBuilder scheduleDetail(final ScheduleDetail scheduleDetail) {
                this.scheduleDetail = scheduleDetail;
                return this;
            }

            public PreResBuilder doctor(final Doctor doctor) {
                this.doctor = doctor;
                return this;
            }

            public PreRes build() {
                return new PreRes(this.patient, this.scheduleInfo, this.scheduleDetail, this.doctor);
            }

            public String toString() {
                return "RegisterRecordControllerVO.PreRes.PreResBuilder(patient=" + this.patient + ", scheduleInfo=" + this.scheduleInfo + ", scheduleDetail=" + this.scheduleDetail + ", doctor=" + this.doctor + ")";
            }
        }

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
