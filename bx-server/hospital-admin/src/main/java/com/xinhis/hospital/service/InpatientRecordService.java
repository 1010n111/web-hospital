package com.xinhis.hospital.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.mapper.InpatientRecordMapper;
import com.xinhis.hospital.model.InpatientRecord;
import com.xinhis.hospital.vo.admin.InpatientRecordQueryVo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

/**
 * 住院病历服务，负责住院记录列表查询与分页封装。
 */
@Service
public class InpatientRecordService extends ServiceImpl<InpatientRecordMapper, InpatientRecord> {
    private static final Logger log = LoggerFactory.getLogger(InpatientRecordService.class);

    /**
     * 获取住院记录分页信息。
     *
     * @param inpatientRecordQueryVo 住院记录查询条件
     * @return 分页数据；当前实现保留原有返回值行为
     */
    public TableDataInfo getInpatientRecordPageInfo(InpatientRecordQueryVo inpatientRecordQueryVo) {
        log.debug("查询住院记录分页信息，条件对象是否为空={}", inpatientRecordQueryVo == null);
        return null;
    }
}
