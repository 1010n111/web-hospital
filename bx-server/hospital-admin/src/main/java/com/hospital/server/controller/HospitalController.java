package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.bean.BeanUtil;
import com.alibaba.fastjson.JSON;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.base.BaseController;
import com.hospital.server.model.Hospital;
import com.hospital.server.service.HospitalService;
import com.hospital.server.vo.HospitalVo;
import org.apache.commons.lang3.StringUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 医院信息管理控制器。
 */
@RequestMapping({"/t/hospital"})
@RestController
@RequiredArgsConstructor
public class HospitalController extends BaseController {

    private final HospitalService hospitalService;

    /**
     * 获取医院列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:hospital:list')")
    public AjaxResult list() {
        List<Hospital> list = this.hospitalService.list();
        return AjaxResult.success(list);
    }

    /**
     * 根据ID查询医院信息。
     */
    @RequestMapping({"/getById"})
    public AjaxResult getById(Long id) {
        this.logger.info("getById id:{}", id);
        Hospital hospital = this.hospitalService.getById(id);
        this.logger.info("hospital info:{}", JSON.toJSONString(hospital));
        return AjaxResult.success(hospital);
    }

    /**
     * 新增医院信息。
     */
    @PostMapping({"/save"})
    @PreAuthorize("@ss.hasPermi('t:hospital:save')")
    public AjaxResult save(@RequestBody HospitalVo vo) {
        AjaxResult validationResult = this.validate(vo);
        if (validationResult != null) {
            return validationResult;
        }
        Hospital hospital = new Hospital();
        BeanUtil.copyProperties(vo, hospital);
        return toAjax(this.hospitalService.save(hospital));
    }

    /**
     * 修改医院信息。
     */
    @PostMapping({"/update"})
    @PreAuthorize("@ss.hasPermi('t:hospital:update')")
    public AjaxResult update(@RequestBody HospitalVo vo) {
        AjaxResult validationResult = this.validate(vo);
        if (validationResult != null) {
            return validationResult;
        }
        Hospital hospital = new Hospital();
        BeanUtil.copyProperties(vo, hospital);
        return toAjax(this.hospitalService.updateById(hospital));
    }

    private AjaxResult validate(HospitalVo vo) {
        if (vo == null) {
            return AjaxResult.error("请求参数不能为空");
        }
        if (StringUtils.isBlank(vo.getName())) {
            return AjaxResult.error("医院名称不能为空");
        }
        if (StringUtils.isBlank(vo.getShortName())) {
            return AjaxResult.error("医院简称不能为空");
        }
        if (StringUtils.isBlank(vo.getCode())) {
            return AjaxResult.error("医院编码不能为空");
        }
        return null;
    }

    /**
     * 删除医院信息。
     */
    @PostMapping({"/removeById"})
    @PreAuthorize("@ss.hasPermi('t:hospital:remove')")
    public AjaxResult removeById(Long id) {
        return toAjax(this.hospitalService.removeById(id));
    }
}
