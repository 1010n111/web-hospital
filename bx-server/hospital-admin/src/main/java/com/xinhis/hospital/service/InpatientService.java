package com.xinhis.hospital.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.mapper.InpatientInfoMapper;
import com.xinhis.hospital.model.InpatientInfo;
import org.springframework.stereotype.Service;

/**
 * 住院患者服务，封装住院信息的基础管理能力。
 */
@Service
public class InpatientService extends ServiceImpl<InpatientInfoMapper, InpatientInfo> {
}
