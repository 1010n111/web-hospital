package com.hospital.server.task;

import com.hospital.server.service.weapp.PayRecordBackupService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Slf4j
@Component
public class PayRecordBackupTask {

    private final PayRecordBackupService payRecordBackupService;

    public PayRecordBackupTask(PayRecordBackupService payRecordBackupService) {
        this.payRecordBackupService = payRecordBackupService;
    }

    @Scheduled(cron = "0 0 2 * * ?", zone = "Asia/Shanghai")
    public void autoBackup() {
        log.info("开始执行支付记录每日备份定时任务");
        try {
            int count = payRecordBackupService.backupPreviousDay();
            log.info("支付记录每日备份定时任务执行成功，本次新增备份记录数量：{}", count);
        } catch (Exception ex) {
            log.error("支付记录每日备份定时任务执行异常", ex);
        }
        log.info("结束执行支付记录每日备份定时任务");
    }
}
