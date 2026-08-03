package com.xinhis.hospital.model.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.xinhis.hospital.vo.RespHisMzChargedVo;
import lombok.Data;

import java.util.List;

/**
 * 门诊收费数据包装视图。
 */
@Data
public class RespHisMzChargedVoBox {
    /** HIS门诊收费主信息。 */
    private RespHisMzChargedVo respHisMzCharged;
    /** HIS门诊收费明细包装列表。 */
    private List<ReqHisMzChargedDetailVoBox> respHisMzChargedDetailVoBoxList;

    /**
     * 是否展示缴费按钮。
     *
     * @return 是否显示
     */
    @JsonProperty("showPaymentBtn")
    public boolean isShowPaymentBtn() {
        return true;
    }

}
