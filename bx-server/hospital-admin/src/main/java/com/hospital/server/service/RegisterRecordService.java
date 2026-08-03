package com.hospital.server.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.mapper.RegisterRecordMapper;
import com.hospital.server.model.RegisterRecord;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

/**
 * 挂号记录服务，负责挂号流水记录的基础 CRUD 操作。
 */
@Service
public class RegisterRecordService extends ServiceImpl<RegisterRecordMapper, RegisterRecord> {
    private static final Logger log = LoggerFactory.getLogger(RegisterRecordService.class);
}
