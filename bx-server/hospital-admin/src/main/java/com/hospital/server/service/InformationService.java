package com.hospital.server.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.mapper.InformationMapper;
import com.hospital.server.model.Information;
import org.springframework.stereotype.Service;

/**
 * 信息管理服务，负责医院基础信息相关的增删改查能力封装。
 */
@Service
public class InformationService extends ServiceImpl<InformationMapper, Information> {
}
