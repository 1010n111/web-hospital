package com.xinhis.hospital.service;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.mapper.QuestionnaireAnswerMapper;
import com.xinhis.hospital.model.QuestionnaireAnswer;
import com.xinhis.hospital.utils.PageUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

/**
 * 问卷答卷服务，负责答卷列表的分页查询。
 */
@Service
public class QuestionnaireAnswerService extends ServiceImpl<QuestionnaireAnswerMapper, QuestionnaireAnswer> {
    private static final Logger log = LoggerFactory.getLogger(QuestionnaireAnswerService.class);

    /**
     * 获取问卷答卷分页数据。
     *
     * @return 分页表格数据
     */
    public TableDataInfo getQuestionnaireAnswerPageInfo() {
        List<Map<String, Object>> list = this.baseMapper.getQuestionnaireAnswerList(PageUtils.buildPage());
        log.debug("查询问卷答卷分页完成，记录数={}", list == null ? 0 : list.size());
        return PageUtils.buildDataInfo(list);
    }
}
