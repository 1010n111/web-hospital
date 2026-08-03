package com.hospital.server.service;

import cn.hutool.core.bean.BeanUtil;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.hospital.server.config.QuestionConfig;
import com.hospital.server.deepseek.client.DeepSeekSpringClient;
import com.hospital.server.model.vo.RespDeepDetailVo;
import com.hospital.server.service.weapp.CheckResultService;
import com.hospital.server.service.weapp.DeepSeekService;
import com.hospital.server.utils.RedisCache;
import com.hospital.server.vo.RespHisSurveyDetailVo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.util.CollectionUtils;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class AnalyzeAnalyzeStrategy implements AnalyzeStrategy {
    private static final Logger log = LoggerFactory.getLogger(AnalyzeAnalyzeStrategy.class);
    private final DeepSeekSpringClient deepSeekSpringClient;
    private final RedisCache redisCache;
    private final CheckResultService checkResultService;
    private final QuestionConfig questionConfig;

    public AnalyzeAnalyzeStrategy(DeepSeekSpringClient deepSeekSpringClient, RedisCache redisCache, CheckResultService checkResultService, QuestionConfig questionConfig) {
        this.deepSeekSpringClient = deepSeekSpringClient;
        this.redisCache = redisCache;
        this.checkResultService = checkResultService;
        this.questionConfig = questionConfig;
    }

    @Override // com.hospital.server.service.AnalyzeStrategy
    public SseEmitter execute(String streamId, Integer userId, Map<String, Object> bizMap) {
        log.info("报告分析。。。。。。。");
        String bizId = bizMap.get("bizId").toString();
        List<RespHisSurveyDetailVo> detail = this.checkResultService.detail(bizId);
        if (CollectionUtils.isEmpty(detail)) {
            return DeepSeekService.createErrorEmitter("未找到报告信息！");
        }
        List<RespDeepDetailVo> collect = detail.stream().map(item -> {
            return BeanUtil.copyProperties(item, RespDeepDetailVo.class, new String[0]);
        }).collect(Collectors.toList());
        String param = convertToJson(collect);
        if (param == null) {
            return DeepSeekService.createErrorEmitter("解析数据时发生异常");
        }
        log.info("检查结果串：{}", param);
        String question = this.questionConfig.getMessage() + ":" + param;
        log.info("问题串：{}", question);
        return this.deepSeekSpringClient.getAnswerStream(userId, question);
    }

    private String convertToJson(List<RespDeepDetailVo> collect) {
        try {
            ObjectMapper objectMapper = new ObjectMapper();
            return objectMapper.writeValueAsString(collect);
        } catch (Exception e) {
            log.error("解析异常", e);
            return null;
        }
    }
}
