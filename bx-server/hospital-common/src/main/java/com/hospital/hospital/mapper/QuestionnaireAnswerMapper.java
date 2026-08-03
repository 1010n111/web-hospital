package com.hospital.server.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.hospital.server.model.QuestionnaireAnswer;

import java.util.List;
import java.util.Map;

/**
 * 问卷答题记录数据持久层接口。
 */
public interface QuestionnaireAnswerMapper extends BaseMapper<QuestionnaireAnswer> {
    /**
     * 分页查询问卷答题列表。
     */
    List<Map<String, Object>> getQuestionnaireAnswerList(Page page);
}
