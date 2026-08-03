package com.xinhis.hospital.service;

import lombok.RequiredArgsConstructor;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.mapper.QuestionnaireMapper;
import com.xinhis.hospital.model.Questionnaire;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

/**
 * 问卷服务，负责问卷主表及其明细项的组合查询。
 */
@Service
@RequiredArgsConstructor
public class QuestionnaireService extends ServiceImpl<QuestionnaireMapper, Questionnaire> {

    private static final Logger log = LoggerFactory.getLogger(QuestionnaireService.class);

    private final QuestionnaireItemsService questionnaireItemsService;

    /**
     * 根据问卷 ID 查询问卷并加载题目明细。
     *
     * @param id 问卷主键
     * @return 问卷对象，若存在则附带题目列表
     */
    public Questionnaire getById(Long id) {
        Questionnaire questionnaire = this.baseMapper.selectById(id);
        if (questionnaire != null) {
            questionnaire.setItems(this.questionnaireItemsService.getItems(id));
            log.debug("加载问卷详情成功，questionnaireId={}, itemCount={}", id, questionnaire.getItems() == null ? 0 : questionnaire.getItems().size());
        } else {
            log.debug("查询问卷详情未命中，questionnaireId={}", id);
        }
        return questionnaire;
    }
}
