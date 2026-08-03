package com.xinhis.hospital.controller;

import com.xinhis.hospital.config.servlet.RequestHelper;
import com.xinhis.hospital.config.servlet.ResponseHelper;
import com.xinhis.hospital.model.Department;
import com.xinhis.hospital.service.weapp.DepartmentService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class DepartmentController {
    private static final Logger log = LoggerFactory.getLogger(DepartmentController.class);
    private final DepartmentService departmentService;

    public DepartmentController(DepartmentService departmentService) {
        this.departmentService = departmentService;
    }

    /**
     * 按关键字搜索科室。
     */
    @GetMapping({"/api/department/searchByKeyword"})
    public Object searchByKeyword(RequestHelper request) {
        String keyword = request.getString("keyword", null);
        log.info("请求/api/department/searchByKeyword，keyword:{}", keyword);
        return ResponseHelper.succeed().data(this.departmentService.list(null, null, null, keyword));
    }

    /**
     * 查询科室列表。
     */
    @GetMapping({"/api/department/list"})
    public Object list(RequestHelper request) {
        Integer parentId = request.getInteger("parentId", null);
        Integer currentId = request.getInteger("currentId", null);
        Integer special = request.getInteger("special", null);
        String keyword = request.getString("keyword", null);
        log.info("请求/api/department/list，parentId:{}，currentId:{}，special:{}，keyword:{}", parentId, currentId, special, keyword);
        return ResponseHelper.succeed().data(this.departmentService.list(parentId, currentId, special, keyword));
    }

    /**
     * 查询科室详情。
     */
    @GetMapping({"/api/department/detail"})
    public Object detail(RequestHelper request) {
        Integer departmentId = request.getInteger("departmentId", null);
        log.info("请求/api/department/detail，departmentId:{}", departmentId);
        Department data = this.departmentService.detail(departmentId);
        log.info("科室详情查询完成，departmentId:{}", departmentId);
        return ResponseHelper.succeed().data(data);
    }
}
