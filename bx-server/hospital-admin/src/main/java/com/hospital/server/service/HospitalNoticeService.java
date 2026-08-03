package com.hospital.server.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.mapper.HospitalNoticeMapper;
import com.hospital.server.model.HospitalNotice;
import org.springframework.stereotype.Service;

/**
 * 医院公告服务，封装公告信息的基础 CRUD 操作。
 */
@Service
public class HospitalNoticeService extends ServiceImpl<HospitalNoticeMapper, HospitalNotice> {
}
