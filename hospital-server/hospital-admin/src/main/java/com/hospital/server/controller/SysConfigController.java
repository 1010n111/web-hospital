package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import com.hospital.server.annotation.RepeatSubmit;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.model.SysConfig;
import com.hospital.server.service.SysConfigService;
import com.hospital.server.utils.ExcelUtil;
import com.hospital.server.utils.SecurityUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 参数配置控制器。
 */
@RequestMapping({"/system/config"})
@RestController
@RequiredArgsConstructor
public class SysConfigController extends BaseController {

    private final SysConfigService configService;

    /**
     * 获取参数列表。
     */
    @GetMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('system:config:list')")
    public TableDataInfo list(SysConfig config) {
        return this.configService.selectPageConfigList(config);
    }

    /**
     * 导出参数数据。
     */
    @GetMapping({"/export"})
    @PreAuthorize("@ss.hasPermi('system:config:export')")
    public AjaxResult export(SysConfig config) {
        List<SysConfig> list = this.configService.selectConfigList(config);
        ExcelUtil<SysConfig> util = new ExcelUtil<>(SysConfig.class);
        return util.exportExcel(list, "参数数据");
    }

    /**
     * 获取参数详情。
     */
    @GetMapping({"/{configId}"})
    @PreAuthorize("@ss.hasPermi('system:config:query')")
    public AjaxResult getInfo(@PathVariable Long configId) {
        return AjaxResult.success(this.configService.selectConfigById(configId));
    }

    /**
     * 根据参数键名获取配置。
     */
    @GetMapping({"/configKey/{configKey}"})
    public AjaxResult getConfigKey(@PathVariable String configKey) {
        return AjaxResult.success(this.configService.selectConfigByKey(configKey));
    }

    /**
     * 新增参数。
     */
    @PostMapping
    @RepeatSubmit
    @PreAuthorize("@ss.hasPermi('system:config:add')")
    public AjaxResult add(@Validated @RequestBody SysConfig config) {
        if ("1".equals(this.configService.checkConfigKeyUnique(config))) {
            return AjaxResult.error("新增参数'" + config.getConfigName() + "'失败，参数键名已存在");
        }
        config.setCreateBy(SecurityUtils.getUsername());
        return toAjax(this.configService.insertConfig(config));
    }

    /**
     * 修改参数。
     */
    @PutMapping
    @PreAuthorize("@ss.hasPermi('system:config:edit')")
    public AjaxResult edit(@Validated @RequestBody SysConfig config) {
        if ("1".equals(this.configService.checkConfigKeyUnique(config))) {
            return AjaxResult.error("修改参数'" + config.getConfigName() + "'失败，参数键名已存在");
        }
        config.setUpdateBy(SecurityUtils.getUsername());
        return toAjax(this.configService.updateConfig(config));
    }

    /**
     * 删除参数。
     */
    @DeleteMapping({"/{configIds}"})
    @PreAuthorize("@ss.hasPermi('system:config:remove')")
    public AjaxResult remove(@PathVariable Long[] configIds) {
        return toAjax(this.configService.deleteConfigByIds(configIds));
    }

    /**
     * 清理参数缓存。
     */
    @DeleteMapping({"/clearCache"})
    @PreAuthorize("@ss.hasPermi('system:config:remove')")
    public AjaxResult clearCache() {
        this.configService.clearCache();
        return AjaxResult.success();
    }
}
