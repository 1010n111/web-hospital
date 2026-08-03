package com.hospital.server.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.mapper.InpatientInfoMapper;
import com.hospital.server.model.InpatientInfo;
import org.springframework.stereotype.Service;

/**
 * 住院患者服务，封装住院信息的基础管理能力。
 */
@Service
public class InpatientService extends ServiceImpl<InpatientInfoMapper, InpatientInfo> {
}
