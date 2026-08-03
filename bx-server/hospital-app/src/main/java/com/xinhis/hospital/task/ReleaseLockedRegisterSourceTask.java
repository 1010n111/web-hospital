package com.xinhis.hospital.task;

import com.xinhis.hospital.service.weapp.RegisterRecordService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
public class ReleaseLockedRegisterSourceTask {
    private static final Logger log = LoggerFactory.getLogger(ReleaseLockedRegisterSourceTask.class);

    @Autowired
    private RegisterRecordService registerRecordService;

    @Scheduled(cron = "0 */5 * * * ?")
    public void autoRelease() {
        log.info("开始执行释放超时号源定时任务");
        try {
            int cnt = this.registerRecordService.autoRelease();
            log.info("释放超时号源定时任务执行成功，本次释放号源数量：{}", cnt);
        } catch (Exception ex) {
            log.error("释放超时号源定时任务执行异常", ex);
        }
        log.info("结束执行释放超时号源定时任务");
    }


}
