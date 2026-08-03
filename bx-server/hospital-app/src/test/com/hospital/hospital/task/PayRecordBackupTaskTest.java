package com.hospital.server.task;

import com.hospital.server.mapper.PayRecordMapper;
import com.hospital.server.service.weapp.PayRecordBackupService;
import org.junit.jupiter.api.Test;

import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Date;

import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;
import static org.junit.jupiter.api.Assertions.assertEquals;

class PayRecordBackupTaskTest {

    @Test
    void autoBackupDelegatesToBackupService() {
        RecordingPayRecordBackupService service = new RecordingPayRecordBackupService(3, null);
        PayRecordBackupTask task = new PayRecordBackupTask(service);

        task.autoBackup();

        assertEquals(1, service.callCount);
    }

    @Test
    void autoBackupCatchesBackupException() {
        RecordingPayRecordBackupService service = new RecordingPayRecordBackupService(0, new RuntimeException("backup failed"));
        PayRecordBackupTask task = new PayRecordBackupTask(service);

        assertDoesNotThrow(task::autoBackup);
        assertEquals(1, service.callCount);
    }

    private static class RecordingPayRecordBackupService extends PayRecordBackupService {
        private final int returnValue;
        private final RuntimeException exception;
        private int callCount;

        RecordingPayRecordBackupService(int returnValue, RuntimeException exception) {
            super(noopMapper());
            this.returnValue = returnValue;
            this.exception = exception;
        }

        @Override
        public int backupPreviousDay() {
            callCount++;
            if (exception != null) {
                throw exception;
            }
            return returnValue;
        }
    }

    private static PayRecordMapper noopMapper() {
        return (PayRecordMapper) Proxy.newProxyInstance(
                PayRecordMapper.class.getClassLoader(),
                new Class<?>[]{PayRecordMapper.class},
                new InvocationHandler() {
                    @Override
                    public Object invoke(Object proxy, Method method, Object[] args) {
                        if ("backupPayRecordsByCreateTimeRange".equals(method.getName())) {
                            return 0;
                        }
                        if ("toString".equals(method.getName())) {
                            return "NoopPayRecordMapper";
                        }
                        throw new UnsupportedOperationException(method.getName());
                    }
                });
    }
}
