package com.hospital.server.controller;

import com.hospital.server.base.AjaxResult;
import com.hospital.server.exception.CustomException;
import com.hospital.server.model.Department;
import com.hospital.server.model.RegisterType;
import com.hospital.server.model.ScheduleInfo;
import com.hospital.server.service.DepartmentService;
import com.hospital.server.service.RegisterTypeService;
import com.hospital.server.service.ScheduleDetailService;
import com.hospital.server.service.ScheduleService;
import com.hospital.server.utils.RedisCache;
import com.hospital.server.vo.ScheduleInfoVo;
import java.math.BigDecimal;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class ScheduleControllerTest {

    @InjectMocks
    private ScheduleController scheduleController;

    @Mock
    private ScheduleService scheduleService;

    @Mock
    private ScheduleDetailService scheduleDetailService;

    @Mock
    private RegisterTypeService registerTypeService;

    @Mock
    private DepartmentService departmentService;

    @Mock
    private RedisCache redisCache;

    @BeforeEach
    void setUp() {
        RegisterType registerType = new RegisterType();
        registerType.setName("普通号");
        registerType.setRegisterFee(BigDecimal.ONE);
        registerType.setCheckFee(BigDecimal.ZERO);
        when(this.registerTypeService.getOne(any())).thenReturn(registerType);
    }

    @Test
    void saveKeepsSubmittedDeptIdWhenPresent() {
        ScheduleInfoVo vo = buildScheduleInfoVo();
        vo.setDeptId(288);
        vo.setHisDeptId("his-dept-id");
        when(this.scheduleService.saveSchedule(any())).thenReturn(1);

        AjaxResult result = this.scheduleController.save(vo);

        ArgumentCaptor<ScheduleInfo> captor = ArgumentCaptor.forClass(ScheduleInfo.class);
        verify(this.scheduleService).saveSchedule(captor.capture());
        verify(this.departmentService, never()).getDepartmentByHisId(any());
        Assertions.assertEquals(200, result.getCode());
        Assertions.assertEquals(288, captor.getValue().getDeptId());
    }

    @Test
    void saveResolvesHisDeptIdWhenDeptIdMissing() {
        ScheduleInfoVo vo = buildScheduleInfoVo();
        vo.setHisDeptId("78c0ef58-f108-4456-87a0-f954872e3710");
        Department department = new Department();
        department.setId(289);
        when(this.departmentService.getDepartmentByHisId(vo.getHisDeptId())).thenReturn(department);
        when(this.scheduleService.saveSchedule(any())).thenReturn(1);

        AjaxResult result = this.scheduleController.save(vo);

        ArgumentCaptor<ScheduleInfo> captor = ArgumentCaptor.forClass(ScheduleInfo.class);
        verify(this.scheduleService).saveSchedule(captor.capture());
        Assertions.assertEquals(200, result.getCode());
        Assertions.assertEquals(289, captor.getValue().getDeptId());
    }

    @Test
    void saveLeavesExistingDepartmentValidationWhenHisDeptIdMissingLocally() {
        ScheduleInfoVo vo = buildScheduleInfoVo();
        vo.setHisDeptId("missing-his-dept-id");
        when(this.departmentService.getDepartmentByHisId(vo.getHisDeptId())).thenReturn(null);
        when(this.scheduleService.saveSchedule(any())).thenThrow(new CustomException("科室不存在"));

        CustomException exception = Assertions.assertThrows(CustomException.class, () -> this.scheduleController.save(vo));

        ArgumentCaptor<ScheduleInfo> captor = ArgumentCaptor.forClass(ScheduleInfo.class);
        verify(this.scheduleService).saveSchedule(captor.capture());
        Assertions.assertEquals("科室不存在", exception.getMessage());
        Assertions.assertNull(captor.getValue().getDeptId());
    }

    private ScheduleInfoVo buildScheduleInfoVo() {
        ScheduleInfoVo vo = new ScheduleInfoVo();
        vo.setDoctorId(1040);
        vo.setVisitDate("2026-05-28");
        vo.setVisitType(1);
        vo.setSpecial(0);
        vo.setIntervalMin(30);
        vo.setTotalNum(5);
        vo.setBeginTime("08:00");
        vo.setEndTime("12:00");
        vo.setRegTypeId("04268c65-d749-4e31-9ffe-b79c157b38f1");
        return vo;
    }
}
