package com.hospital.server.service.aliapp.dto;

import com.hospital.server.model.AlipayCommerceMedicalRecord;
import lombok.Data;

import java.util.Map;

@Data
public class PayDTO {
    private String buyerId;
    private String outTradeNo;
    private String totalAmount;
    private String subject;
    private Map<String, Object> body;
    private Boolean isInsurancePay;
    private AlipayCommerceMedicalRecord medicalRecord;
    private String insurancePayScene;
    private String payOrdId;

    PayDTO(final String buyerId, final String outTradeNo, final String totalAmount, final String subject, final Map<String, Object> body, final Boolean isInsurancePay, final AlipayCommerceMedicalRecord medicalRecord, final String insurancePayScene, final String payOrdId) {
        this.insurancePayScene = "OUTPATIENT";
        this.buyerId = buyerId;
        this.outTradeNo = outTradeNo;
        this.totalAmount = totalAmount;
        this.subject = subject;
        this.body = body;
        this.isInsurancePay = isInsurancePay;
        this.medicalRecord = medicalRecord;
        this.insurancePayScene = insurancePayScene;
        this.payOrdId = payOrdId;
    }

    public static PayDTOBuilder builder() {
        return new PayDTOBuilder();
    }

    public static class PayDTOBuilder {
        private String buyerId;
        private String outTradeNo;
        private String totalAmount;
        private String subject;
        private Map<String, Object> body;
        private Boolean isInsurancePay;
        private AlipayCommerceMedicalRecord medicalRecord;
        private String insurancePayScene;
        private String payOrdId;

        PayDTOBuilder() {
        }

        public PayDTOBuilder buyerId(final String buyerId) {
            this.buyerId = buyerId;
            return this;
        }

        public PayDTOBuilder outTradeNo(final String outTradeNo) {
            this.outTradeNo = outTradeNo;
            return this;
        }

        public PayDTOBuilder totalAmount(final String totalAmount) {
            this.totalAmount = totalAmount;
            return this;
        }

        public PayDTOBuilder subject(final String subject) {
            this.subject = subject;
            return this;
        }

        public PayDTOBuilder body(final Map<String, Object> body) {
            this.body = body;
            return this;
        }

        public PayDTOBuilder isInsurancePay(final Boolean isInsurancePay) {
            this.isInsurancePay = isInsurancePay;
            return this;
        }

        public PayDTOBuilder medicalRecord(final AlipayCommerceMedicalRecord medicalRecord) {
            this.medicalRecord = medicalRecord;
            return this;
        }

        public PayDTOBuilder insurancePayScene(final String insurancePayScene) {
            this.insurancePayScene = insurancePayScene;
            return this;
        }

        public PayDTOBuilder payOrdId(final String payOrdId) {
            this.payOrdId = payOrdId;
            return this;
        }

        public PayDTO build() {
            return new PayDTO(this.buyerId, this.outTradeNo, this.totalAmount, this.subject, this.body, this.isInsurancePay, this.medicalRecord, this.insurancePayScene, this.payOrdId);
        }

        public String toString() {
            return "PayDTO.PayDTOBuilder(buyerId=" + this.buyerId + ", outTradeNo=" + this.outTradeNo + ", totalAmount=" + this.totalAmount + ", subject=" + this.subject + ", body=" + this.body + ", isInsurancePay=" + this.isInsurancePay + ", medicalRecord=" + this.medicalRecord + ", insurancePayScene=" + this.insurancePayScene + ", payOrdId=" + this.payOrdId + ")";
        }
    }

}