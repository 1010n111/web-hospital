package com.hospital.server.service.aliapp;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.mapper.AlipayCommerceMedicalRecordMapper;
import com.hospital.server.model.AlipayCommerceMedicalRecord;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AlipayCommerceMedicalRecordService extends ServiceImpl<AlipayCommerceMedicalRecordMapper, AlipayCommerceMedicalRecord> {
    private static final Logger log = LoggerFactory.getLogger(AlipayCommerceMedicalRecordService.class);

    /* JADX WARN: Multi-variable type inference failed */
    public AlipayCommerceMedicalRecord getLastRecordByUserId(Integer userId) {
        // 按用户取最近一条医保授权记录。
        log.info("查询用户最近医保授权记录，userId={}", userId);
        QueryWrapper<AlipayCommerceMedicalRecord> queryWrapper = new QueryWrapper<>();
        ((queryWrapper.lambda().eq(AlipayCommerceMedicalRecord::getPayUserId, userId.toString())).orderByDesc(AlipayCommerceMedicalRecord::getId)).last("limit 1");
        AlipayCommerceMedicalRecord record = getOne(queryWrapper);
        log.info("查询用户最近医保授权记录结果，userId={}, hasRecord={}", userId, record != null);
        return record;
    }

    public Integer getNextId() {
        // 取当前最大ID加一，供后续业务占位使用。
        QueryWrapper<AlipayCommerceMedicalRecord> queryWrapper = new QueryWrapper<>();
        queryWrapper.lambda().orderByDesc(AlipayCommerceMedicalRecord::getId);
        List<AlipayCommerceMedicalRecord> list = list(queryWrapper);
        if (list == null || list.size() == 0) {
            log.info("医保授权记录表为空，nextId=1");
            return 1;
        }
        AlipayCommerceMedicalRecord record = list.get(0);
        Integer id = record.getId();
        Integer nextId = Integer.valueOf(id.intValue() + 1);
        log.info("计算医保授权记录nextId，currentId={}, nextId={}", id, nextId);
        return nextId;
    }
}
