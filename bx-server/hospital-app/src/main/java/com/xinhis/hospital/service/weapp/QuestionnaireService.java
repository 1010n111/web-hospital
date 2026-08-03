package com.xinhis.hospital.service.weapp;

import cn.hutool.core.bean.BeanUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.core.Assert;
import com.xinhis.hospital.core.PaginationResult;
import com.xinhis.hospital.mapper.QuestionnaireAnswerMapper;
import com.xinhis.hospital.mapper.QuestionnaireItemMapper;
import com.xinhis.hospital.mapper.QuestionnaireMapper;
import com.xinhis.hospital.model.Questionnaire;
import com.xinhis.hospital.model.QuestionnaireAnswer;
import com.xinhis.hospital.model.QuestionnaireItem;
import com.xinhis.hospital.vo.app.QuestionnaireControllerVO;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class QuestionnaireService extends ServiceImpl<QuestionnaireMapper, Questionnaire> {
    private final QuestionnaireItemMapper questionnaireItemMapper;
    private final QuestionnaireAnswerMapper questionnaireAnswerMapper;

    public QuestionnaireService(QuestionnaireItemMapper questionnaireItemMapper, QuestionnaireAnswerMapper questionnaireAnswerMapper) {
        this.questionnaireItemMapper = questionnaireItemMapper;
        this.questionnaireAnswerMapper = questionnaireAnswerMapper;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public PaginationResult<Questionnaire> questionnaireList(Integer pageIndex) {
        LambdaQueryWrapper<Questionnaire> query = new LambdaQueryWrapper<Questionnaire>().orderByDesc(Questionnaire::getBeginDate);
        Page<Questionnaire> page = (Page) this.baseMapper.selectPage(new Page(pageIndex.intValue(), 10), query);
        return PaginationResult.newInstance(Long.valueOf(page.getTotal()), page.getRecords(), pageIndex, 10);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public QuestionnaireControllerVO.DetailRes detail(Integer id, Integer userId) {
        Assert.notNull(id, "ID参数不能为空");
        Questionnaire questionnaire = this.baseMapper.selectById(id);
        Assert.notNull(questionnaire, "问卷信息未找到");
        QuestionnaireControllerVO.DetailRes res = new QuestionnaireControllerVO.DetailRes();
        BeanUtil.copyProperties(questionnaire, res);
        LambdaQueryWrapper<QuestionnaireItem> query = (new LambdaQueryWrapper<QuestionnaireItem>().eq(QuestionnaireItem::getQuestionnaireId, id)).orderByAsc(QuestionnaireItem::getId);
        LambdaQueryWrapper<QuestionnaireAnswer> query2 = (new LambdaQueryWrapper<QuestionnaireAnswer>().eq(QuestionnaireAnswer::getQuestionnaireId, id)).eq(QuestionnaireAnswer::getUserId, userId);
        Integer selectCount = this.questionnaireAnswerMapper.selectCount(query2);
        res.setHasAnswer(selectCount.intValue() > 0);
        List<QuestionnaireItem> questionnaireItems = this.questionnaireItemMapper.selectList(query);
        List<QuestionnaireControllerVO.DetailItem> detailItems = questionnaireItems.stream().map(item -> {
            QuestionnaireControllerVO.DetailItem i = new QuestionnaireControllerVO.DetailItem();
            BeanUtil.copyProperties(item, i);
            return i;
        }).collect(Collectors.toList());
        res.setDetailItems(detailItems);
        return res;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public void answer(Integer userId, QuestionnaireControllerVO.AnswerReq dto) {
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.notNull(dto, "参数内容不能为空");
        Integer questionnaireId = dto.getQuestionnaireId();
        Assert.notNull(questionnaireId, "问卷ID参数不能为空");
        List<QuestionnaireControllerVO.AnswerItem> answerItems = dto.getAnswerItems();
        Assert.notEmpty(answerItems, "答题内容不能为空");
        LambdaQueryWrapper<QuestionnaireAnswer> query = (new LambdaQueryWrapper<QuestionnaireAnswer>().eq(QuestionnaireAnswer::getQuestionnaireId, questionnaireId)).eq(QuestionnaireAnswer::getUserId, userId);
        Integer selectCount = this.questionnaireAnswerMapper.selectCount(query);
        if (selectCount.intValue() > 0) {
            return;
        }
        answerItems.forEach(item -> {
            QuestionnaireAnswer answer = new QuestionnaireAnswer();
            answer.setUserId(userId);
            answer.setPatientId(0);
            answer.setQuestionnaireId(questionnaireId);
            answer.setItemId(item.getItemId().toString());
            answer.setItemName(item.getItemName());
            answer.setItemAnswer(item.getItemAnswer());
            answer.setCreateBy("");
            answer.setCreateTime(new Date());
            answer.setUpdateBy("");
            answer.setUpdateTime(new Date());
            this.questionnaireAnswerMapper.insert(answer);
        });
    }
}
