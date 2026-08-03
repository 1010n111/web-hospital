package com.xinhis.hospital.task;

import com.xinhis.hospital.service.weapp.HisSyncService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
public class SyncHisStatusTask {
    private static final Logger log = LoggerFactory.getLogger(SyncHisStatusTask.class);

    @Autowired
    private HisSyncService hisSyncService;

    @Scheduled(cron = "0 */5 * * * ?")
    public void autoSyncPayRecordSyncStatus() {
        log.info("开始执行支付记录同步HIS状态定时任务");
        try {
            int cnt = this.hisSyncService.autoSyncPayRecordSyncStatus();
            log.info("支付记录同步HIS状态定时任务执行成功，本次同步数量：{}", cnt);
        } catch (Exception ex) {
            log.error("支付记录同步HIS状态定时任务执行异常", ex);
        }
        log.info("结束执行支付记录同步HIS状态定时任务");
    }

    @Scheduled(cron = "0 */5 * * * ?")
    public void autoCancelRegisterSyncStatus() {
        log.info("开始执行取消挂号同步HIS状态定时任务");
        try {
            int cnt = this.hisSyncService.autoCancelRegisterSyncStatus();
            log.info("取消挂号同步HIS状态定时任务执行成功，本次同步数量：{}", cnt);
        } catch (Exception ex) {
            log.error("取消挂号同步HIS状态定时任务执行异常", ex);
        }
        log.info("结束执行取消挂号同步HIS状态定时任务");
    }
}
