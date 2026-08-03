package com.hospital.server.service;

import com.hospital.server.deepseek.client.DeepSeekSpringClient;
import com.hospital.server.utils.RedisCache;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.util.Map;

@Service
public class MessageAnalyzeStrategy implements AnalyzeStrategy {
    private static final Logger log = LoggerFactory.getLogger(MessageAnalyzeStrategy.class);
    private final RedisCache redisCache;
    private final DeepSeekSpringClient deepSeekSpringClient;

    public MessageAnalyzeStrategy(RedisCache redisCache, DeepSeekSpringClient deepSeekSpringClient) {
        this.redisCache = redisCache;
        this.deepSeekSpringClient = deepSeekSpringClient;
    }

    @Override // com.hospital.server.service.AnalyzeStrategy
    public SseEmitter execute(String streamId, Integer userId, Map<String, Object> bizMap) {
        log.info("Ai对话。。。。。。。");
        if (bizMap == null) {
            log.info("没有找到对应的缓存问题");
            return null;
        }
        String question = bizMap.get("message").toString();
        return this.deepSeekSpringClient.getAnswerStream(userId, question);
    }
}
