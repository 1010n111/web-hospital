package com.xinhis.hospital.dto;

import lombok.Data;

import java.util.List;

/**
 * 云胶片正式接口 DTO 集合，按云胶片服务返回结构定义内部数据类。
 */
public interface CloudFilmDto {
    /** 云胶片检查记录。 */
    @Data
    class cloudFilm {
        /** 检查流水号。 */
        private String number;
        /** 影像号。 */
        private String imageNo;
        /** 检查日期。 */
        private String imageDate;
        /** 影像展示标识。 */
        private String imageDisplay;
        /** 影像提示信息。 */
        private String imageTips;
        /** 患者来源。 */
        private String patientFrom;
        /** 检查项目。 */
        private String examination;
        /** 检查设备。 */
        private String instrument;
        /** 检查科室。 */
        private String checkDept;
        /** 检查部位或项目名称。 */
        private String checkItem;
        /** 申请科室。 */
        private String requestDept;
        /** 申请医生。 */
        private String requestDoctor;
        /** 诊断描述。 */
        private String diagnosis;
        /** 报告访问地址。 */
        private String reportUrl;
        /** 影像地址列表。 */
        private List<ImageUrlDto> imageUrls;

        public cloudFilm() {
        }

        public cloudFilm(final String number, final String imageNo, final String imageDate, final String imageDisplay, final String imageTips, final String patientFrom, final String examination, final String instrument, final String checkDept, final String checkItem, final String requestDept, final String requestDoctor, final String diagnosis, final String reportUrl, final List<ImageUrlDto> imageUrls) {
            this.number = number;
            this.imageNo = imageNo;
            this.imageDate = imageDate;
            this.imageDisplay = imageDisplay;
            this.imageTips = imageTips;
            this.patientFrom = patientFrom;
            this.examination = examination;
            this.instrument = instrument;
            this.checkDept = checkDept;
            this.checkItem = checkItem;
            this.requestDept = requestDept;
            this.requestDoctor = requestDoctor;
            this.diagnosis = diagnosis;
            this.reportUrl = reportUrl;
            this.imageUrls = imageUrls;
        }

    }

    /** 单个影像地址。 */
    @Data
    class ImageUrlDto {
        /** 影像日期。 */
        private String imageDate;
        /** 影像访问地址。 */
        private String url;

        public ImageUrlDto() {
        }

        public ImageUrlDto(final String imageDate, final String url) {
            this.imageDate = imageDate;
            this.url = url;
        }

    }
}
