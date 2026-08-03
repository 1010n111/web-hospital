package com.xinhis.hospital.service;

import cn.hutool.core.date.DateUtil;
import com.xinhis.hospital.model.ScheduleInfo;
import com.xinhis.hospital.utils.SecurityUtils;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.mockito.MockedStatic;
import org.mockito.Mockito;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.annotation.Rollback;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.Date;

/**
 * @author huangguochao
 * @date 2022/2/18 9:07 AM
 * @apiNote
 */
@Slf4j
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.MOCK)
class ScheduleServiceTest {

    @Resource
    private ScheduleService scheduleService;

    @Resource
    private HisDoctorPlanSyncService hisDoctorPlanSyncService;

    @Test
    void saveSchedule() {
        ScheduleInfo scheduleInfo = new ScheduleInfo();
        scheduleInfo.setBeginTime(DateUtil.parse("2022-02-18 09:00", "yyyy-MM-dd HH:mm"));
        scheduleInfo.setEndTime(DateUtil.parse("2022-02-18 17:00", "yyyy-MM-dd HH:mm"));
        scheduleInfo.setDoctorId(11);
        scheduleInfo.setVisitType(1);
        scheduleInfo.setVisitDate(new Date());
        scheduleInfo.setTotalNum(30);
        scheduleInfo.setIntervalMin(30);
        scheduleInfo.setDeptId(22);
        scheduleService.saveSchedule(scheduleInfo);
    }

    @Test
//    @Transactional
//    @Rollback
    void syncHisDoctorPlan() {
        try (MockedStatic<SecurityUtils> mockedSecurityUtils = Mockito.mockStatic(SecurityUtils.class)) {
            mockedSecurityUtils.when(SecurityUtils::getUsername).thenReturn("admin");
            hisDoctorPlanSyncService.syncHisDoctorPlan();
        }
    }
}
