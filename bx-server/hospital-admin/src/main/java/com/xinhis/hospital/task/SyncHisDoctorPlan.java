package com.xinhis.hospital.task;

import lombok.RequiredArgsConstructor;
import com.xinhis.hospital.service.ScheduleService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;


/**
 * HIS 医生排班计划同步定时任务。
 */
@Component
@RequiredArgsConstructor
public class SyncHisDoctorPlan {
    private static final Logger log = LoggerFactory.getLogger(SyncHisDoctorPlan.class);

    private final ScheduleService scheduleService;

    /**
     * 每天 23 点自动同步 HIS 医生排班计划。
     */
    @Scheduled(cron = "0 0 23 * * ?", zone = "Asia/Shanghai")
    public void autoSyncPayRecordSyncStatus() {
        long startTime = System.currentTimeMillis();
        log.info("开始执行同步 HIS 排班任务");
        try {
            this.scheduleService.syncHisDoctorPlan();
            log.info("同步 HIS 排班任务执行成功，耗时：{}ms", System.currentTimeMillis() - startTime);
        } catch (Exception ex) {
            log.error("同步 HIS 排班任务执行异常，耗时：{}ms", System.currentTimeMillis() - startTime, ex);
        }
        log.info("结束执行同步 HIS 排班任务");
    }
}
