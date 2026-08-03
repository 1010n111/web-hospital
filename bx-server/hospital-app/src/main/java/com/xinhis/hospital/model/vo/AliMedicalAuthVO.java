package com.xinhis.hospital.model.vo;

import lombok.Data;

/**
 * 支付宝医保授权视图。
 */
@Data
public class AliMedicalAuthVO {
    /** 跳转地址。 */
    private String jump;
    /** 授权标识。 */
    private String authId;
    /** 授权链接。 */
    private String authUrl;
    /** 医保授权记录ID。 */
    private Integer medialAuthId;

}
