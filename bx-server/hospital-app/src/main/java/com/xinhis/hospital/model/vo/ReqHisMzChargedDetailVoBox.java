package com.xinhis.hospital.model.vo;

import com.xinhis.hospital.vo.RespHisMzChargedDetailVo;
import lombok.Data;

/**
 * 门诊收费明细请求包装视图。
 */
@Data
public class ReqHisMzChargedDetailVoBox {
    /** 门诊记录ID。 */
    private Integer outpatientRecordId;
    /** 是否已同步门诊记录。 */
    private boolean outpatientRecordSync;
    /** HIS门诊收费明细。 */
    private RespHisMzChargedDetailVo respHisMzChargedDetailVo;

}
