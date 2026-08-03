package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.base.BaseController;
import com.hospital.server.dto.RegisterTypeDTO;
import com.hospital.server.model.RegisterType;
import com.hospital.server.service.RegisterTypeService;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.validation.Valid;
import java.util.List;

/**
 * 挂号类型管理控制器。
 */
@RequestMapping({"/t/register-type"})
@RestController
@RequiredArgsConstructor
public class RegisterTypeController extends BaseController {

    private final RegisterTypeService registerTypeService;

    /**
     * 获取挂号类型列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:register-type:list')")
    public AjaxResult list() {
        List<RegisterType> list = this.registerTypeService.list();
        return AjaxResult.success(list);
    }

    /**
     * 同步HIS挂号类型。
     */
    @PostMapping({"/syncHis"})
    @PreAuthorize("@ss.hasPermi('t:register-type:sync')")
    public AjaxResult syncHis() {
        this.registerTypeService.syncHis();
        return AjaxResult.success();
    }

    /**
     * 获取挂号类型选项。
     */
    @RequestMapping({"/getRegisterTypeOptions"})
    public AjaxResult getRegisterTypeOptions() {
        List<RegisterType> list = this.registerTypeService.getRegisterTypeOptions();
        return AjaxResult.success(list);
    }

    /**
     * 更新挂号类型状态。
     */
    @PostMapping({"/updateStatus"})
    public AjaxResult updateStatus(@Valid RegisterTypeDTO registerTypeDTO) {
        boolean ret = this.registerTypeService.updateStatus(registerTypeDTO.getId(), registerTypeDTO.getStatus());
        return AjaxResult.success(Boolean.valueOf(ret));
    }
}
