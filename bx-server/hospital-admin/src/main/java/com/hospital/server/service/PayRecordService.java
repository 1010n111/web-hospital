package com.hospital.server.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.mapper.PayRecordMapper;
import com.hospital.server.model.PayRecord;
import com.hospital.server.utils.PageUtils;
import com.hospital.server.vo.PayRecordVo;
import org.springframework.stereotype.Service;

/**
 * 后台支付记录查询服务，避免在日志中输出支付流水明细或患者信息。
 */
@Service
public class PayRecordService extends ServiceImpl<PayRecordMapper, PayRecord> {
    /**
     * 按支付类型、支付模式和姓名条件分页查询支付记录。
     */
    public TableDataInfo getPayRecordPageInfo(PayRecordVo payRecordVo) {
        return PageUtils.buildDataInfo(this.baseMapper.getPayRecordList(PageUtils.buildPage(), payRecordVo.getPayType(), payRecordVo.getPayModel(), payRecordVo.getName()));
    }
}
