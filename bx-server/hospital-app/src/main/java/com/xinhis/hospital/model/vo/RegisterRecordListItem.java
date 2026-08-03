package com.xinhis.hospital.model.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.xinhis.hospital.vo.RespHisRegisterRecordVo;
import com.xinhis.hospital.vo.app.RegisterRecordControllerVO;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;

import java.util.Objects;

/**
 * 挂号记录列表项视图。
 */
@Data
@EqualsAndHashCode(callSuper = false)
@ToString(callSuper = false)
public class RegisterRecordListItem extends RespHisRegisterRecordVo {
    /** 挂号记录信息。 */
    private RegisterRecordControllerVO.ListItem registerRecord;
    /** 是否来自 HIS 记录。 */
    private boolean hisRecord;

    /**
     * 是否允许退款。
     *
     * @return 是否可退
     */
    @JsonProperty("allowRefund")
    public boolean isAllowRefund() {
        return this.hisRecord ? "1".equals(getStatus()) && Objects.nonNull(this.registerRecord) : this.registerRecord.getStatus().intValue() == 0 || this.registerRecord.getStatus().intValue() == 1;
    }

    /**
     * 是否允许重新缴费。
     *
     * @return 是否可重缴
     */
    @JsonProperty("allowRepay")
    public boolean isAllowRepay() {
        return !this.hisRecord && Objects.nonNull(this.registerRecord) && this.registerRecord.getStatus().intValue() == 0;
    }
}
