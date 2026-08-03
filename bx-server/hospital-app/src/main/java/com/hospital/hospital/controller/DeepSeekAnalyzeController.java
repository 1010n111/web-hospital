package com.hospital.server.controller;

import com.hospital.server.config.security.User;
import com.hospital.server.config.security.UserDetailsServiceImpl;
import com.hospital.server.constant.Constants;
import com.hospital.server.service.weapp.DeepSeekService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
public class DeepSeekAnalyzeController {
    private static final Logger log = LoggerFactory.getLogger(DeepSeekAnalyzeController.class);
    private final DeepSeekService deepSeekService;
    private final UserDetailsServiceImpl userDetailsService;

    public DeepSeekAnalyzeController(DeepSeekService deepSeekService, UserDetailsServiceImpl userDetailsService) {
        this.deepSeekService = deepSeekService;
        this.userDetailsService = userDetailsService;
    }

    /**
     * 初始化DeepSeek流式分析消息。
     */
    @PostMapping({"/api/deepseek/init-stream"})
    public Map<String, String> saveMessage(@RequestBody Map<String, Object> body) {
        log.info("请求/api/deepseek/init-stream，bodyKeys:{}", body == null ? null : body.keySet());
        return this.deepSeekService.saveMessage(body);
    }

    /**
     * 建立DeepSeek流式分析连接。
     */
    @GetMapping(value = {"/api/deepseek/stream"}, produces = {MediaType.TEXT_EVENT_STREAM_VALUE})
    public Object interrogation(@RequestParam(Constants.TOKEN) String token, @RequestParam("streamId") String streamId) {
        log.info("请求/api/deepseek/stream，streamId:{}", streamId);
        User userDetails = (User) this.userDetailsService.loadUserByToken(token);
        if (userDetails == null) {
            log.warn("DeepSeek流式分析连接失败，token无效，streamId:{}", streamId);
            return DeepSeekService.createErrorEmitter("token 无效");
        }
        log.info("DeepSeek流式分析连接校验通过，streamId:{}，userId:{}", streamId, userDetails.getUserId());
        return this.deepSeekService.analyze(streamId, userDetails.getUserId());
    }
}
