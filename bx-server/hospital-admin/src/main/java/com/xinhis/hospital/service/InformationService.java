package com.xinhis.hospital.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.mapper.InformationMapper;
import com.xinhis.hospital.model.Information;
import org.springframework.stereotype.Service;

/**
 * 信息管理服务，负责医院基础信息相关的增删改查能力封装。
 */
@Service
public class InformationService extends ServiceImpl<InformationMapper, Information> {
}
