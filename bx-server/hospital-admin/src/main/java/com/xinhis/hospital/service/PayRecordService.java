package com.xinhis.hospital.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.mapper.PayRecordMapper;
import com.xinhis.hospital.model.PayRecord;
import com.xinhis.hospital.utils.PageUtils;
import com.xinhis.hospital.vo.PayRecordVo;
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
