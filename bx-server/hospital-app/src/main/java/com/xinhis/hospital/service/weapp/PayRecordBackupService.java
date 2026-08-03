package com.xinhis.hospital.service.weapp;

import com.xinhis.hospital.mapper.PayRecordMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.Clock;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Date;

@Slf4j
@Service
public class PayRecordBackupService {

    private static final ZoneId SHANGHAI_ZONE = ZoneId.of("Asia/Shanghai");

    private final PayRecordMapper payRecordMapper;
    private final Clock clock;

    @Autowired
    public PayRecordBackupService(PayRecordMapper payRecordMapper) {
        this(payRecordMapper, Clock.system(SHANGHAI_ZONE));
    }

    PayRecordBackupService(PayRecordMapper payRecordMapper, Clock clock) {
        this.payRecordMapper = payRecordMapper;
        this.clock = clock;
    }

    public int backupPreviousDay() {
        LocalDate currentDate = LocalDate.now(clock.withZone(SHANGHAI_ZONE));
        LocalDate backupDate = currentDate.minusDays(1);

        Date startTime = Date.from(backupDate.atStartOfDay(SHANGHAI_ZONE).toInstant());
        Date endTime = Date.from(currentDate.atStartOfDay(SHANGHAI_ZONE).toInstant());
        java.sql.Date sqlBackupDate = java.sql.Date.valueOf(backupDate);

        int count = payRecordMapper.backupPayRecordsByCreateTimeRange(startTime, endTime, sqlBackupDate);
        log.info("支付记录备份完成，backupDate={}，insertedRows={}", backupDate, count);
        return count;
    }
}
