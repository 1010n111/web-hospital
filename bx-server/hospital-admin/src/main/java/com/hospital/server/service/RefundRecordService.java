package com.hospital.server.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.mapper.RefundRecordMapper;
import com.hospital.server.model.RefundRecord;
import com.hospital.server.utils.PageUtils;
import com.hospital.server.vo.RefundRecordVo;
import org.springframework.stereotype.Service;

import java.util.Map;

/**
 * 后台退款记录查询服务，避免在日志中输出退款流水明细或患者信息。
 */
@Service
public class RefundRecordService extends ServiceImpl<RefundRecordMapper, RefundRecord> {
    /**
     * 按支付类型、支付模式和姓名条件分页查询退款记录。
     */
    public TableDataInfo getRefundRecordPageInfo(RefundRecordVo recordVo) {
        Page<Map<String, Object>> page = this.baseMapper.getRefundRecordList(PageUtils.buildPage(), recordVo.getPayType(), recordVo.getPayModel(), recordVo.getName());
        return PageUtils.buildDataInfo(page);
    }
}
