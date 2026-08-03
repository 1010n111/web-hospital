package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.service.QuestionnaireAnswerService;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 问卷答卷管理控制器。
 */
@RequestMapping({"/t/questionnaire/answer"})
@RestController
@RequiredArgsConstructor
public class QuestionnaireAnswerController extends BaseController {

    private final QuestionnaireAnswerService questionnaireAnswerService;

    /**
     * 分页查询问卷答卷列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:questionnaire:answer:list')")
    public TableDataInfo list() {
        return this.questionnaireAnswerService.getQuestionnaireAnswerPageInfo();
    }
}
