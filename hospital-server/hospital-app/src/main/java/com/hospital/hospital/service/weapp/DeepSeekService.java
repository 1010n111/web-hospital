package com.hospital.server.service.weapp;

import com.hospital.server.config.security.User;
import com.hospital.server.core.SecurityUtils;
import com.hospital.server.service.AnalyzeStrategy;
import com.hospital.server.service.AnalyzeStrategyFactory;
import com.hospital.server.utils.RedisCache;
import org.apache.commons.lang3.ObjectUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

@Service
public class DeepSeekService {
    private static final Logger log = LoggerFactory.getLogger(DeepSeekService.class);
    private final RedisCache redisCache;
    private final AnalyzeStrategyFactory strategyFactory;

    public DeepSeekService(RedisCache redisCache, AnalyzeStrategyFactory strategyFactory) {
        this.redisCache = redisCache;
        this.strategyFactory = strategyFactory;
    }

    public static SseEmitter createErrorEmitter(String message) {
        try {
            SseEmitter emitter = new SseEmitter();
            emitter.send(SseEmitter.event().data(message));
            emitter.complete();
            return emitter;
        } catch (IOException e) {
            log.error("发送错误信息时出错", e);
            return null;
        }
    }

    public SseEmitter analyze(String streamId, Integer userId) {
        Map<String, Object> cacheMap = this.redisCache.getCacheMap(getUserAskAICacheKey(userId, streamId));
        if (cacheMap == null) {
            return createErrorEmitter("streamId无效！");
        }
        AnalyzeStrategy strategy = this.strategyFactory.getStrategy(cacheMap.get("bizType").toString());
        if (strategy != null) {
            return strategy.execute(streamId, userId, cacheMap);
        }
        return createErrorEmitter("不支持的策略类型");
    }

    private String getUserAskAICacheKey(Integer userId, String streamId) {
        return "AI-STREAM:" + userId + ":" + streamId;
    }

    public Map<String, String> saveMessage(Map<String, Object> body) {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        Map<String, String> map = new HashMap<>();
        if (ObjectUtils.isEmpty(body.get("bizType"))) {
            return map;
        }
        String bizType = body.get("bizType").toString();
        log.info("bizType:  {}", bizType);
        String uuid = UUID.randomUUID().toString();
        this.redisCache.setCacheMap(getUserAskAICacheKey(userId, uuid), body);
        this.redisCache.expire(getUserAskAICacheKey(userId, uuid), 120L);
        map.put("streamId", uuid);
        return map;
    }
}
