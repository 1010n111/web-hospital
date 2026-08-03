package com.xinhis.hospital.controller;

import com.xinhis.hospital.config.servlet.RequestHelper;
import com.xinhis.hospital.config.servlet.ResponseHelper;
import com.xinhis.hospital.core.Assert;
import com.xinhis.hospital.core.PaginationResult;
import com.xinhis.hospital.model.Information;
import com.xinhis.hospital.service.weapp.InformationService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class InformationController {
    private static final Logger log = LoggerFactory.getLogger(InformationController.class);
    private final InformationService informationService;

    public InformationController(InformationService informationService) {
        this.informationService = informationService;
    }

    /**
     * 查询资讯列表。
     */
    @GetMapping({"/api/information/list"})
    public Object list(RequestHelper request) {
        Integer pageIndex = request.getPageIndex();
        Integer type = request.getInteger("typeId", null);
        log.info("请求/api/information/list，pageIndex:{}，typeId:{}", pageIndex, type);
        PaginationResult<Information> data = this.informationService.list(pageIndex, type);
        log.info("资讯列表查询完成，pageIndex:{}，typeId:{}", pageIndex, type);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询资讯详情。
     */
    @GetMapping({"/api/information/detail"})
    public Object detail(RequestHelper request) {
        Integer id = request.getInteger("id", null);
        log.info("请求/api/information/detail，id:{}", id);
        Assert.notNull(id, "ID参数不能为空");
        Information data = this.informationService.getById(id);
        log.info("资讯详情查询完成，id:{}", id);
        return ResponseHelper.succeed().data(data);
    }
}
