package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.bean.BeanUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.xinhis.hospital.base.AjaxResult;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.model.Questionnaire;
import com.xinhis.hospital.service.QuestionnaireItemsService;
import com.xinhis.hospital.service.QuestionnaireService;
import com.xinhis.hospital.utils.PageUtils;
import com.xinhis.hospital.vo.QuestionnairelVo;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 问卷管理控制器。
 */
@RequestMapping({"/t/questionnaire"})
@RestController
@RequiredArgsConstructor
public class QuestionnaireController extends BaseController {

    private final QuestionnaireService questionnaireService;

    private final QuestionnaireItemsService questionnaireItemsService;

    /* JADX WARN: Multi-variable type inference failed */
    /**
     * 分页查询问卷列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:questionnaire:list')")
    public TableDataInfo list() {
        LambdaQueryWrapper lqw = new LambdaQueryWrapper<Questionnaire>().orderByDesc(Questionnaire::getId);
        Page page = this.questionnaireService.page(PageUtils.buildPage(), lqw);
        return PageUtils.buildDataInfo(page);
    }

    /**
     * 根据ID查询问卷。
     */
    @RequestMapping({"/getById"})
    public AjaxResult getById(Long id) {
        Questionnaire t = this.questionnaireService.getById(id);
        return AjaxResult.success(t);
    }

    /**
     * 新增问卷。
     */
    @PostMapping({"/save"})
    @PreAuthorize("@ss.hasPermi('t:questionnaire:save')")
    public AjaxResult save(QuestionnairelVo vo) {
        Questionnaire t = new Questionnaire();
        BeanUtil.copyProperties(vo, t);
        return toAjax(this.questionnaireService.save(t));
    }

    /**
     * 修改问卷。
     */
    @PostMapping({"/update"})
    @PreAuthorize("@ss.hasPermi('t:questionnaire:update')")
    public AjaxResult update(QuestionnairelVo vo) {
        Questionnaire t = new Questionnaire();
        BeanUtil.copyProperties(vo, t);
        return toAjax(this.questionnaireService.updateById(t));
    }

    /**
     * 删除问卷。
     */
    @PostMapping({"/removeById"})
    @PreAuthorize("@ss.hasPermi('t:questionnaire:remove')")
    public AjaxResult removeById(Long id) {
        return toAjax(this.questionnaireService.removeById(id));
    }

    /**
     * 保存问卷题目。
     */
    @PostMapping({"/saveItems"})
    @PreAuthorize("@ss.hasPermi('t:questionnaire:update')")
    public AjaxResult saveItems(String json) {
        return toAjax(this.questionnaireItemsService.saveItems(json));
    }
}
