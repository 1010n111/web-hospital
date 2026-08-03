package com.hospital.server.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.hospital.server.model.HospitalNotice;

import java.util.List;

/**
 * 医院公告数据持久层接口。
 */
public interface HospitalNoticeMapper extends BaseMapper<HospitalNotice> {
    /**
     * 查询公告列表。
     */
    List<HospitalNotice> selectNoticeList();
}
