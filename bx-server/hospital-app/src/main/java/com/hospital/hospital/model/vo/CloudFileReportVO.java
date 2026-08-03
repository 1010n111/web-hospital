package com.hospital.server.model.vo;

import lombok.Data;

/**
 * 云影像报告视图。
 */
@Data
public class CloudFileReportVO {
    /** 患者姓名。 */
    private String patientName;
    /** 患者手机号。 */
    private String patientPhone;
    /** 报告状态。 */
    private String status;
    /** 检查日期。 */
    private String checkDate;
    /** 报告内容一。 */
    private String contentOne;
    /** 报告内容二。 */
    private String contentTwo;
    /** 报告内容三。 */
    private String contentThree;
    /** 检查唯一标识。 */
    private String studyInsUID;

}
