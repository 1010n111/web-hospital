package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import com.hospital.server.annotation.Log;
import com.hospital.server.base.AjaxResult;
import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.enums.BusinessType;
import com.hospital.server.model.SysDictType;
import com.hospital.server.service.SysDictTypeService;
import com.hospital.server.utils.ExcelUtil;
import com.hospital.server.utils.SecurityUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 字典类型控制器。
 */
@RequestMapping({"/system/dict/type"})
@RestController
@RequiredArgsConstructor
public class SysDictTypeController extends BaseController {

    private final SysDictTypeService dictTypeService;

    /**
     * 获取字典类型列表。
     */
    @GetMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('system:dict:list')")
    public TableDataInfo list(SysDictType dictType) {
        return this.dictTypeService.selectPageDictTypeList(dictType);
    }

    /**
     * 导出字典类型数据。
     */
    @GetMapping({"/export"})
    @Log(title = "字典类型", businessType = BusinessType.EXPORT)
    @PreAuthorize("@ss.hasPermi('system:dict:export')")
    public AjaxResult export(SysDictType dictType) {
        List<SysDictType> list = this.dictTypeService.selectDictTypeList(dictType);
        ExcelUtil<SysDictType> util = new ExcelUtil<>(SysDictType.class);
        return util.exportExcel(list, "字典类型");
    }

    /**
     * 获取字典类型详情。
     */
    @GetMapping({"/{dictId}"})
    @PreAuthorize("@ss.hasPermi('system:dict:query')")
    public AjaxResult getInfo(@PathVariable Long dictId) {
        return AjaxResult.success(this.dictTypeService.selectDictTypeById(dictId));
    }

    /**
     * 新增字典类型。
     */
    @PostMapping
    @PreAuthorize("@ss.hasPermi('system:dict:add')")
    @Log(title = "字典类型", businessType = BusinessType.INSERT)
    public AjaxResult add(@Validated @RequestBody SysDictType dict) {
        if ("1".equals(this.dictTypeService.checkDictTypeUnique(dict))) {
            return AjaxResult.error("新增字典'" + dict.getDictName() + "'失败，字典类型已存在");
        }
        dict.setCreateBy(SecurityUtils.getUsername());
        return toAjax(this.dictTypeService.insertDictType(dict));
    }

    /**
     * 修改字典类型。
     */
    @PutMapping
    @PreAuthorize("@ss.hasPermi('system:dict:edit')")
    @Log(title = "字典类型", businessType = BusinessType.UPDATE)
    public AjaxResult edit(@Validated @RequestBody SysDictType dict) {
        if ("1".equals(this.dictTypeService.checkDictTypeUnique(dict))) {
            return AjaxResult.error("修改字典'" + dict.getDictName() + "'失败，字典类型已存在");
        }
        dict.setUpdateBy(SecurityUtils.getUsername());
        return toAjax(this.dictTypeService.updateDictType(dict));
    }

    /**
     * 删除字典类型。
     */
    @DeleteMapping({"/{dictIds}"})
    @PreAuthorize("@ss.hasPermi('system:dict:remove')")
    @Log(title = "字典类型", businessType = BusinessType.DELETE)
    public AjaxResult remove(@PathVariable Long[] dictIds) {
        return toAjax(this.dictTypeService.deleteDictTypeByIds(dictIds));
    }

    /**
     * 清理字典缓存。
     */
    @DeleteMapping({"/clearCache"})
    @PreAuthorize("@ss.hasPermi('system:dict:remove')")
    @Log(title = "字典类型", businessType = BusinessType.CLEAN)
    public AjaxResult clearCache() {
        this.dictTypeService.clearCache();
        return AjaxResult.success();
    }

    /**
     * 获取字典类型下拉选项。
     */
    @GetMapping({"/optionselect"})
    public AjaxResult optionselect() {
        List<SysDictType> dictTypes = this.dictTypeService.selectDictTypeAll();
        return AjaxResult.success(dictTypes);
    }
}
