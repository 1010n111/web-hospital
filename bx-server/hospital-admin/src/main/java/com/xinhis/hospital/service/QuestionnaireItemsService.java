package com.xinhis.hospital.service;

import com.alibaba.fastjson.JSON;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.mapper.QuestionnaireItemMapper;
import com.xinhis.hospital.model.QuestionnaireItem;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 问卷题目服务，负责题目列表查询、覆盖式保存与旧数据清理。
 */
@Service
public class QuestionnaireItemsService extends ServiceImpl<QuestionnaireItemMapper, QuestionnaireItem> {
    private static final Logger log = LoggerFactory.getLogger(QuestionnaireItemsService.class);

    /**
     * 根据问卷 ID 查询题目列表。
     *
     * @param questionnaireId 问卷主键
     * @return 题目列表
     */
    public List<QuestionnaireItem> getItems(Long questionnaireId) {
        log.debug("查询问卷题目列表，questionnaireId={}", questionnaireId);
        return list(new LambdaQueryWrapper<QuestionnaireItem>().eq(QuestionnaireItem::getQuestionnaireId, questionnaireId));
    }

    /**
     * 覆盖保存问卷题目：先删除旧题目，再批量写入新题目。
     *
     * @param json 题目 JSON 数组
     * @return 实际插入条数
     */
    public int saveItems(String json) {
        List<QuestionnaireItem> items = JSON.parseArray(json, QuestionnaireItem.class);
        if (items == null || items.size() <= 0) {
            throw new CustomException("保存的内容不能为空");
        }
        log.debug("开始保存问卷题目，itemCount={}", items.size());
        int cnt = 0;
        for (QuestionnaireItem item : items) {
            if (cnt == 0) {
                deleteOldItems(item);
            }
            cnt += this.baseMapper.insert(item);
        }
        log.debug("问卷题目保存完成，insertCount={}", cnt);
        return cnt;
    }

    /**
     * 删除指定问卷的历史题目。
     *
     * @param item 题目对象，用于定位所属问卷
     * @return 删除条数
     */
    private int deleteOldItems(QuestionnaireItem item) {
        log.debug("清理旧问卷题目，questionnaireId={}", item == null ? null : item.getQuestionnaireId());
        return this.baseMapper.delete(new LambdaUpdateWrapper<QuestionnaireItem>().eq(QuestionnaireItem::getQuestionnaireId, item.getQuestionnaireId()));
    }
}
