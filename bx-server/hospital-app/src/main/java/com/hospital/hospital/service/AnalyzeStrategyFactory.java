package com.hospital.server.service;

import com.hospital.server.config.QuestionConfig;
import com.hospital.server.deepseek.client.DeepSeekSpringClient;
import com.hospital.server.enums.BizTypeEnum;
import com.hospital.server.service.weapp.CheckResultService;
import com.hospital.server.utils.RedisCache;
import org.springframework.stereotype.Component;

@Component
public class AnalyzeStrategyFactory {
    private final RedisCache redisCache;
    private final DeepSeekSpringClient deepSeekSpringClient;
    private final CheckResultService checkResultService;
    private final QuestionConfig questionConfig;

    public AnalyzeStrategyFactory(RedisCache redisCache, DeepSeekSpringClient deepSeekSpringClient, CheckResultService checkResultService, QuestionConfig questionConfig) {
        this.redisCache = redisCache;
        this.deepSeekSpringClient = deepSeekSpringClient;
        this.checkResultService = checkResultService;
        this.questionConfig = questionConfig;
    }

    public AnalyzeStrategy getStrategy(String type) {
        if (type.equals(BizTypeEnum.message.getValue())) {
            return new MessageAnalyzeStrategy(this.redisCache, this.deepSeekSpringClient);
        }
        if (type.equals(BizTypeEnum.analyze.getValue())) {
            return new AnalyzeAnalyzeStrategy(this.deepSeekSpringClient, this.redisCache, this.checkResultService, this.questionConfig);
        }
        return null;
    }
}
