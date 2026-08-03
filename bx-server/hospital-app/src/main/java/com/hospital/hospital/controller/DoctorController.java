package com.hospital.server.controller;

import com.hospital.server.config.security.User;
import com.hospital.server.config.servlet.RequestHelper;
import com.hospital.server.config.servlet.ResponseHelper;
import com.hospital.server.core.PaginationResult;
import com.hospital.server.core.SecurityUtils;
import com.hospital.server.model.Doctor;
import com.hospital.server.service.weapp.DoctorService;
import com.hospital.server.vo.app.DoctorControllerVO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class DoctorController {
    private static final Logger log = LoggerFactory.getLogger(DoctorController.class);
    private final DoctorService doctorService;

    public DoctorController(DoctorService doctorService) {
        this.doctorService = doctorService;
    }

    /**
     * 查询医生列表。
     */
    @GetMapping({"/api/doctor/list"})
    public Object list(RequestHelper request) {
        Integer pageIndex = request.getPageIndex();
        Integer departmentId = request.getInteger("departmentId", null);
        Integer special = request.getInteger("special", null);
        log.info("请求/api/doctor/list，pageIndex:{}，departmentId:{}，special:{}", pageIndex, departmentId, special);
        PaginationResult<Doctor> data = this.doctorService.list(departmentId, pageIndex, special);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询当前用户关注的医生列表。
     */
    @GetMapping({"/api/doctor/list_follow"})
    public Object listFollow(RequestHelper request) {
        Integer pageIndex = request.getPageIndex();
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        log.info("请求/api/doctor/list_follow，userId:{}，pageIndex:{}", userId, pageIndex);
        PaginationResult<Doctor> data = this.doctorService.listFollow(userId, pageIndex);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询医生详情。
     */
    @GetMapping({"/api/doctor/detail"})
    public Object detail(RequestHelper request) {
        Integer id = request.getInteger("id", null);
        log.info("请求/api/doctor/detail，id:{}", id);
        Doctor doctor = this.doctorService.detail(id);
        return ResponseHelper.succeed().data(doctor);
    }

    /**
     * 查询医生扩展详情。
     */
    @GetMapping({"/api/doctor/detail_more"})
    public Object detailByMore(RequestHelper request) {
        User user;
        Integer id = request.getInteger("id", null);
        try {
            user = SecurityUtils.getAuthenticationUser(false);
        } catch (Exception e) {
            user = null;
        }
        log.info("请求/api/doctor/detail_more，id:{}，hasLogin:{}", id, Boolean.valueOf(user != null));
        DoctorControllerVO.DetailByMoreRes data = this.doctorService.detailByMore(id, user);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询预约确认信息。
     */
    @GetMapping({"/api/doctor/appointment_confirm"})
    public Object appointmentConfirm(RequestHelper request) {
        Integer id = request.getInteger("id", null);
        log.info("请求/api/doctor/appointment_confirm，id:{}", id);
        DoctorControllerVO.AppointmentConfirmRes appointmentConfirmRes = this.doctorService.appointmentConfirm(id);
        return ResponseHelper.succeed().data(appointmentConfirmRes);
    }

    /**
     * 关注医生。
     */
    @GetMapping({"/api/doctor/follow"})
    public Object follow(RequestHelper request) {
        Integer doctorId = request.getInteger("doctorId", null);
        Integer userId = SecurityUtils.getAuthenticationUser().getUserId();
        log.info("请求/api/doctor/follow，userId:{}，doctorId:{}", userId, doctorId);
        this.doctorService.follow(userId, doctorId);
        log.info("关注医生完成，userId:{}，doctorId:{}", userId, doctorId);
        return ResponseHelper.succeed();
    }

    /**
     * 取消关注医生。
     */
    @GetMapping({"/api/doctor/follow_cancel"})
    public Object followCancel(RequestHelper request) {
        Integer doctorId = request.getInteger("doctorId", null);
        Integer userId = SecurityUtils.getAuthenticationUser().getUserId();
        log.info("请求/api/doctor/follow_cancel，userId:{}，doctorId:{}", userId, doctorId);
        this.doctorService.followCancel(userId, doctorId);
        log.info("取消关注医生完成，userId:{}，doctorId:{}", userId, doctorId);
        return ResponseHelper.succeed();
    }
}
