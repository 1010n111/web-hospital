package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.bean.BeanUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.model.Information;
import com.xinhis.hospital.service.InformationService;
import com.xinhis.hospital.utils.PageUtils;
import com.xinhis.hospital.vo.InformationVo;
import org.apache.commons.lang3.StringUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

/**
 * 健康资讯管理控制器。
 */
@RequestMapping({"/t/information"})
@RestController
@RequiredArgsConstructor
public class InformationController extends BaseController {

    private final InformationService informationService;

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 分页查询资讯列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:information:list')")
    public TableDataInfo list(InformationVo vo) {
        LambdaQueryWrapper lqw = new LambdaQueryWrapper<Information>().eq(vo.getType() != null, Information::getType, vo.getType()).like(vo.getTitle() != null, Information::getTitle, vo.getTitle()).orderByDesc(Information::getId);
        Page page = this.informationService.page(PageUtils.buildPage(), lqw);
        return PageUtils.buildDataInfo(page);
    }

    /**
     * 根据ID查询资讯。
     */
    @RequestMapping({"/getById"})
    public AjaxResult getById(Long id) {
        return AjaxResult.success(this.informationService.getById(id));
    }

    /**
     * 新增资讯。
     */
    @PostMapping({"/save"})
    @PreAuthorize("@ss.hasPermi('t:information:save')")
    public AjaxResult save(@RequestBody InformationVo vo) {
        AjaxResult validationResult = this.validate(vo);
        if (validationResult != null) {
            return validationResult;
        }
        Information t = new Information();
        BeanUtil.copyProperties(vo, t);
        return toAjax(this.informationService.save(t));
    }

    /**
     * 修改资讯。
     */
    @PostMapping({"/update"})
    @PreAuthorize("@ss.hasPermi('t:information:update')")
    public AjaxResult update(@RequestBody InformationVo vo) {
        AjaxResult validationResult = this.validate(vo);
        if (validationResult != null) {
            return validationResult;
        }
        Information t = new Information();
        BeanUtil.copyProperties(vo, t);
        return toAjax(this.informationService.updateById(t));
    }

    private AjaxResult validate(InformationVo vo) {
        if (vo == null) {
            return AjaxResult.error("请求参数不能为空");
        }
        if (StringUtils.isBlank(vo.getTitle())) {
            return AjaxResult.error("资讯标题不能为空");
        }
        if (vo.getType() == null) {
            return AjaxResult.error("资讯类型不能为空");
        }
        if (StringUtils.isBlank(vo.getContent())) {
            return AjaxResult.error("资讯内容不能为空");
        }
        return null;
    }

    /**
     * 删除资讯。
     */
    @PostMapping({"/removeById"})
    @PreAuthorize("@ss.hasPermi('t:information:remove')")
    public AjaxResult removeById(Long id) {
        return toAjax(this.informationService.removeById(id));
    }
}
