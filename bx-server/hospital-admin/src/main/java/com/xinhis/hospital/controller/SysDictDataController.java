package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.lang.Validator;
import com.xinhis.hospital.annotation.Log;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.enums.BusinessType;
import com.xinhis.hospital.model.SysDictData;
import com.xinhis.hospital.service.SysDictDataService;
import com.xinhis.hospital.service.SysDictTypeService;
import com.xinhis.hospital.utils.ExcelUtil;
import com.xinhis.hospital.utils.SecurityUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;

/**
 * 字典数据控制器。
 */
@RequestMapping({"/system/dict/data"})
@RestController
@RequiredArgsConstructor
public class SysDictDataController extends BaseController {

    private final SysDictDataService dictDataService;

    private final SysDictTypeService dictTypeService;

    /**
     * 获取字典数据列表。
     */
    @GetMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('system:dict:list')")
    public TableDataInfo list(SysDictData dictData) {
        return this.dictDataService.selectPageDictDataList(dictData);
    }

    /**
     * 导出字典数据。
     */
    @GetMapping({"/export"})
    @Log(title = "字典数据", businessType = BusinessType.EXPORT)
    @PreAuthorize("@ss.hasPermi('system:dict:export')")
    public AjaxResult export(SysDictData dictData) {
        List<SysDictData> list = this.dictDataService.selectDictDataList(dictData);
        ExcelUtil<SysDictData> util = new ExcelUtil<>(SysDictData.class);
        return util.exportExcel(list, "字典数据");
    }

    /**
     * 获取字典数据详情。
     */
    @GetMapping({"/{dictCode}"})
    @PreAuthorize("@ss.hasPermi('system:dict:query')")
    public AjaxResult getInfo(@PathVariable Long dictCode) {
        return AjaxResult.success(this.dictDataService.selectDictDataById(dictCode));
    }

    /**
     * 获取指定字典类型的数据。
     */
    @GetMapping({"/type/{dictType}"})
    public AjaxResult dictType(@PathVariable String dictType) {
        List<SysDictData> data = this.dictTypeService.selectDictDataByType(dictType);
        if (Validator.isNull(data)) {
            data = new ArrayList();
        }
        return AjaxResult.success(data);
    }

    /**
     * 新增字典数据。
     */
    @PostMapping
    @PreAuthorize("@ss.hasPermi('system:dict:add')")
    @Log(title = "字典数据", businessType = BusinessType.INSERT)
    public AjaxResult add(@Validated @RequestBody SysDictData dict) {
        dict.setCreateBy(SecurityUtils.getUsername());
        return toAjax(this.dictDataService.insertDictData(dict));
    }

    /**
     * 修改字典数据。
     */
    @PutMapping
    @PreAuthorize("@ss.hasPermi('system:dict:edit')")
    @Log(title = "字典数据", businessType = BusinessType.UPDATE)
    public AjaxResult edit(@Validated @RequestBody SysDictData dict) {
        dict.setUpdateBy(SecurityUtils.getUsername());
        return toAjax(this.dictDataService.updateDictData(dict));
    }

    /**
     * 删除字典数据。
     */
    @DeleteMapping({"/{dictCodes}"})
    @PreAuthorize("@ss.hasPermi('system:dict:remove')")
    @Log(title = "字典类型", businessType = BusinessType.DELETE)
    public AjaxResult remove(@PathVariable Long[] dictCodes) {
        return toAjax(this.dictDataService.deleteDictDataByIds(dictCodes));
    }
}
