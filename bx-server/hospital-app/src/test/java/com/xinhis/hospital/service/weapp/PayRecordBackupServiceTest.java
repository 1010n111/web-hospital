package com.xinhis.hospital.service.weapp;

import com.xinhis.hospital.mapper.PayRecordMapper;
import org.junit.jupiter.api.Test;

import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.time.Clock;
import java.time.Instant;
import java.time.ZoneId;
import java.util.Date;

import static org.junit.jupiter.api.Assertions.assertEquals;

class PayRecordBackupServiceTest {

    @Test
    void backupPreviousDayUsesShanghaiDayWindow() {
        RecordingPayRecordMapper mapper = new RecordingPayRecordMapper(7);
        ZoneId zone = ZoneId.of("Asia/Shanghai");
        Clock clock = Clock.fixed(Instant.parse("2026-06-09T03:15:00Z"), zone);
        PayRecordBackupService service = new PayRecordBackupService(mapper.proxy(), clock);

        int count = service.backupPreviousDay();

        assertEquals(7, count);
        assertEquals(Date.from(Instant.parse("2026-06-07T16:00:00Z")), mapper.startTime);
        assertEquals(Date.from(Instant.parse("2026-06-08T16:00:00Z")), mapper.endTime);
        assertEquals(java.sql.Date.valueOf("2026-06-08"), mapper.backupDate);
        assertEquals(1, mapper.callCount);
    }

    private static class RecordingPayRecordMapper implements InvocationHandler {
        private final int returnValue;
        private Date startTime;
        private Date endTime;
        private java.sql.Date backupDate;
        private int callCount;

        RecordingPayRecordMapper(int returnValue) {
            this.returnValue = returnValue;
        }

        PayRecordMapper proxy() {
            return (PayRecordMapper) Proxy.newProxyInstance(
                    PayRecordMapper.class.getClassLoader(),
                    new Class<?>[]{PayRecordMapper.class},
                    this);
        }

        @Override
        public Object invoke(Object proxy, Method method, Object[] args) {
            if ("backupPayRecordsByCreateTimeRange".equals(method.getName())) {
                callCount++;
                startTime = (Date) args[0];
                endTime = (Date) args[1];
                backupDate = (java.sql.Date) args[2];
                return returnValue;
            }
            if ("toString".equals(method.getName())) {
                return "RecordingPayRecordMapper";
            }
            throw new UnsupportedOperationException(method.getName());
        }
    }
}
