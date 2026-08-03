package com.hospital.server.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * 按就诊卡号和日期范围查询 HIS 记录的通用请求 VO。
 */
@Data
public class CardNoVO implements Serializable {
    /** 就诊卡号，属于患者敏感信息，不应完整写入日志。 */
    private String cardNo;
    /** 查询开始日期。 */
    private String beginDate;
    /** 查询结束日期。 */
    private String endDate;

    public CardNoVO() {
    }

    public CardNoVO(final String cardNo, final String beginDate, final String endDate) {
        this.cardNo = cardNo;
        this.beginDate = beginDate;
        this.endDate = endDate;
    }

}
