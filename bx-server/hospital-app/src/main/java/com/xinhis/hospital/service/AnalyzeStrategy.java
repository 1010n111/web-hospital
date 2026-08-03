package com.xinhis.hospital.service;

import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.util.Map;

public interface AnalyzeStrategy {
    SseEmitter execute(String streamId, Integer userId, Map<String, Object> bizMap);
}
