package com.hospital.server.model.vo;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.hospital.server.model.OutpatientRecord;
import com.hospital.server.vo.RespHisMzChargedDetailVo;
import com.hospital.server.vo.RespHisMzChargedVo;
import lombok.Data;

import java.util.List;
import java.util.Objects;

/**
 * 门诊记录视图集合。
 */
public interface OutpatientRecordControllerVOThis {
    /**
     * 门诊记录列表项视图。
     */
    @Data
    class ListItem {
        /** HIS门诊收费信息。 */
        private RespHisMzChargedVo respHisMzCharged;
        /** 门诊记录实体。 */
        private OutpatientRecord outpatientRecord;
        /** HIS收费明细列表。 */
        private List<RespHisMzChargedDetailVo> hisMzChargedDetailVos;

        /**
         * 是否已支付。
         *
         * @return 支付状态
         */
        @JsonProperty("hasPayment")
        private boolean isHasPayment() {
            if (Objects.isNull(this.respHisMzCharged)) {
                return false;
            }
            boolean result = "已支付".equals(this.respHisMzCharged.getPayStatus());
            if (!result && Objects.nonNull(this.outpatientRecord)) {
                result = this.outpatientRecord.getStatus().intValue() == 1;
            }
            return result;
        }
    }
}
