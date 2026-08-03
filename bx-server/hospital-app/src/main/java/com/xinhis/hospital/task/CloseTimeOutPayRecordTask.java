package com.xinhis.hospital.task;

import com.xinhis.hospital.service.weapp.PayRecordService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
public class CloseTimeOutPayRecordTask {
    private static final Logger log = LoggerFactory.getLogger(CloseTimeOutPayRecordTask.class);

    @Autowired
    private PayRecordService payRecordService;

    @Scheduled(cron = "0 */5 * * * ?")
    public void autoClose() {
        log.info("开始执行关闭超时支付记录定时任务");
        try {
            int cnt = this.payRecordService.autoCloseTimeoutPay();
            log.info("关闭超时支付记录定时任务执行成功，本次关闭支付记录数量：{}", cnt);
        } catch (Exception ex) {
            log.error("关闭超时支付记录定时任务执行异常", ex);
        }
        log.info("结束执行关闭超时支付记录定时任务");
    }
}
