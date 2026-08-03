package com.hospital.server.service;

import lombok.RequiredArgsConstructor;
import com.hospital.server.mapper.PayRecordMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.Map;

/**
 * 首页服务，聚合首页所需的统计类数据。
 */
@Service
@RequiredArgsConstructor
public class HomeService {

    private static final Logger log = LoggerFactory.getLogger(HomeService.class);

    private final PayRecordMapper payRecordMapper;

    /**
     * 获取首页当天的统计汇总。
     *
     * @return 当日汇总数据，key/value 由 mapper 定义
     */
    public Map<String, Object> getTodaySummary() {
        Map<String, Object> summary = this.payRecordMapper.getTodaySummary();
        log.debug("查询首页今日汇总完成，结果字段数={}", summary == null ? 0 : summary.size());
        return summary;
    }
}
