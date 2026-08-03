package com.xinhis.hospital.deepseek.client;

import ch.qos.logback.classic.ClassicConstants;
import com.alibaba.fastjson.JSON;
import com.xinhis.hospital.constant.Constants;
import com.xinhis.hospital.deepseek.model.DeepSeekMessage;
import com.xinhis.hospital.deepseek.model.DeepSeekRequestModel;
import com.xinhis.hospital.deepseek.model.DeepSeekResponse;
import com.xinhis.hospital.utils.RedisCache;
import okhttp3.*;
import okio.BufferedSource;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import javax.annotation.Resource;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

@Service
public class DeepSeekSpringClient {
    private static final Logger log = LoggerFactory.getLogger(DeepSeekSpringClient.class);
    OkHttpClient client = new OkHttpClient.Builder().connectionPool(new ConnectionPool(5, 5, TimeUnit.MINUTES)).readTimeout(120, TimeUnit.SECONDS).writeTimeout(120, TimeUnit.SECONDS).build();
    @Value("${api.url}")
    private String API_URL;
    @Value("${api.key}")
    private String API_KEY;
    @Value("${api.model}")
    private String API_MODEL;
    @Value("${api.system-role}")
    private String SYSTEM_ROLE;
    @Value("${api.open-completions}")
    private Boolean isCompletions;
    @Value("${api.completions-size}")
    private Integer completionsSize;
    @Resource
    private RedisCache redisCache;

    /**
     * 非流式调用 DeepSeek 接口，直接返回模型回复内容。
     */
    public String getAnswer(String question) throws IOException {
        DeepSeekMessage message = DeepSeekMessage.builder().role(ClassicConstants.USER_MDC_KEY).content(question).build();
        DeepSeekRequestModel requestBody = DeepSeekRequestModel.builder().model(this.API_MODEL).messages(Collections.singletonList(message)).stream(false).build();
        String jsonBody = JSON.toJSONString(requestBody);
        log.info("开始请求DeepSeek非流式接口，model={}，消息数={}", this.API_MODEL, requestBody.getMessages().size());
        Request request = new Request.Builder().url(this.API_URL).post(RequestBody.create(MediaType.get("application/json"), jsonBody)).addHeader("Authorization", Constants.TOKEN_PREFIX + this.API_KEY).build();
        Response response = this.client.newCall(request).execute();
        Throwable th = null;
        try {
            if (response.isSuccessful() && response.body() != null) {
                String resBody = response.body().string();
                log.info("DeepSeek非流式接口响应成功，code={}，响应长度={}", response.code(), resBody.length());
                DeepSeekResponse rn = JSON.parseObject(resBody, DeepSeekResponse.class);
                String content = rn.getChoices().get(0).getMessage().getContent();
                log.info("DeepSeek非流式内容解析完成，内容长度={}", content == null ? 0 : content.length());
                if (response != null) {
                    if (0 != 0) {
                        try {
                            response.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    } else {
                        response.close();
                    }
                }
                return content;
            }
            log.error("请求DeepSeek非流式接口失败，code={}，message={}", response.code(), response.message());
            throw new IOException("Unexpected code " + response);
        } catch (Throwable th3) {
            if (response != null) {
                if (0 != 0) {
                    try {
                        response.close();
                    } catch (Throwable th4) {
                        th.addSuppressed(th4);
                    }
                } else {
                    response.close();
                }
            }
            throw th3;
        }
    }

    private String getAIMessageCacheKey(Integer userId) {
        return "AI-MESSAGE:" + userId;
    }

    /**
     * 根据配置追加系统角色提示词。
     */
    private void addSystemRole(DeepSeekRequestModel deepSeekRequestModel) {
        if (StringUtils.isNotBlank(this.SYSTEM_ROLE)) {
            DeepSeekMessage sysMessage = DeepSeekMessage.builder().role("system").content(this.SYSTEM_ROLE).build();
            deepSeekRequestModel.getMessages().add(sysMessage);
            log.info("已追加DeepSeek系统角色提示词，当前消息数={}", deepSeekRequestModel.getMessages().size());
        }
    }

    /**
     * 执行流式 SSE 请求，并在开启多轮对话时维护 Redis 历史消息。
     */
    private SseEmitter executeSseEmitter(Integer userId, DeepSeekRequestModel deepSeekRequestModel) {
        SseEmitter emitter = new SseEmitter(120000L);
        List<DeepSeekMessage> messages = this.redisCache.getCacheList(getAIMessageCacheKey(userId));
        Boolean isFirst = Boolean.valueOf(messages.isEmpty());
        log.info("准备DeepSeek流式请求，userId={}，历史消息数={}，开启上下文={}", userId, messages.size(), this.isCompletions);
        if (this.isCompletions != null && this.isCompletions.booleanValue()) {
            messages.addAll(deepSeekRequestModel.getMessages());
            log.info("DeepSeek流式请求使用历史上下文，userId={}，合并后消息数={}", userId, messages.size());
        } else {
            messages.clear();
            log.info("DeepSeek流式请求不使用历史上下文，userId={}", userId);
        }
        deepSeekRequestModel.setMessages(messages);
        addSystemRole(deepSeekRequestModel);
        ExecutorService executor = Executors.newSingleThreadExecutor();
        String jsonBody = JSON.toJSONString(deepSeekRequestModel);
        log.info("开始请求DeepSeek流式接口，userId={}，model={}，消息数={}", userId, this.API_MODEL, deepSeekRequestModel.getMessages().size());
        if (this.isCompletions != null && this.isCompletions.booleanValue()) {
            messages.remove(messages.size() - 1);
        }
        StringBuffer messageBuffer = new StringBuffer();
        executor.execute(() -> {
            Response response2 = null;
            Throwable th2 = null;
            try {
                try {
                    try {
                        Request httpRequest = new Request.Builder().url(this.API_URL).addHeader("Authorization", Constants.TOKEN_PREFIX + this.API_KEY).post(RequestBody.create(MediaType.get("application/json"), jsonBody)).build();
                        response2 = this.client.newCall(httpRequest).execute();
                        th2 = null;
                        if (!response2.isSuccessful()) {
                            log.error("DeepSeek流式接口响应失败，userId={}，code={}，message={}", userId, response2.code(), response2.message());
                            emitter.completeWithError(new RuntimeException("API请求失败: " + response2.code()));
                            if (response2 != null) {
                                if (0 != 0) {
                                    try {
                                        response2.close();
                                    } catch (Throwable th3) {
                                        th2.addSuppressed(th3);
                                    }
                                } else {
                                    response2.close();
                                }
                            }
                            executor.shutdown();
                            return;
                        }
                        log.info("DeepSeek流式接口连接成功，userId={}，code={}", userId, response2.code());
                        ResponseBody body = response2.body();
                        BufferedSource source = body.source();
                        while (true) {
                            if (source.exhausted()) {
                                break;
                            }
                            String line = source.readUtf8Line();
                            if (line != null && line.startsWith("data: ")) {
                                String data = line.substring(6).trim();
                                if ("[DONE]".equals(data)) {
                                    log.info("DeepSeek流式响应完成，userId={}，累计内容长度={}", userId, messageBuffer.length());
                                    emitter.send(SseEmitter.event().data("{\"done\":true}"));
                                    emitter.complete();
                                    if (this.isCompletions != null && this.isCompletions.booleanValue() && messageBuffer.length() > 0) {
                                        DeepSeekMessage assistantMessage = new DeepSeekMessage();
                                        assistantMessage.setRole("assistant");
                                        assistantMessage.setContent(messageBuffer.toString());
                                        if (isFirst.booleanValue()) {
                                            messages.add(assistantMessage);
                                            this.redisCache.setCacheList(getAIMessageCacheKey(userId), messages);
                                            log.info("DeepSeek首轮对话已写入缓存，userId={}，缓存消息数={}", userId, messages.size());
                                        } else {
                                            if (this.completionsSize != null && messages.size() > this.completionsSize.intValue() * 2) {
                                                if (messages.size() > 2 && messages.get(0).getRole().equals(ClassicConstants.USER_MDC_KEY)) {
                                                    this.redisCache.popList(getAIMessageCacheKey(userId));
                                                    this.redisCache.popList(getAIMessageCacheKey(userId));
                                                } else if (messages.size() > 2 && messages.get(0).getRole().equals("assistant")) {
                                                    this.redisCache.popList(getAIMessageCacheKey(userId));
                                                }
                                            }
                                            DeepSeekMessage userMessage = deepSeekRequestModel.getMessages().get(deepSeekRequestModel.getMessages().size() - 1);
                                            ArrayList arrayList = new ArrayList();
                                            arrayList.add(userMessage);
                                            arrayList.add(assistantMessage);
                                            this.redisCache.setCacheList(getAIMessageCacheKey(userId), arrayList);
                                            log.info("DeepSeek多轮对话已追加缓存，userId={}，本轮消息数={}", userId, arrayList.size());
                                        }
                                    }
                                } else {
                                    DeepSeekResponse deepSeekResponse = JSON.parseObject(data, DeepSeekResponse.class);
                                    if (this.isCompletions != null && this.isCompletions.booleanValue()) {
                                        List<String> deepseekContentList = deepSeekResponse.getChoices().stream().sorted((c1, c2) -> {
                                            return c1.getIndex() < c2.getIndex() ? 0 : -1;
                                        }).map(dr -> {
                                            return dr.getDelta().getContent();
                                        }).collect(Collectors.toList());
                                        messageBuffer.append(deepseekContentList.stream().collect(Collectors.joining()));
                                    }
                                    if (StringUtils.isNotBlank(data)) {
                                        emitter.send(SseEmitter.event().data(data).id(UUID.randomUUID().toString()).reconnectTime(3000L));
                                    } else {
                                        log.warn("DeepSeek流式响应收到空数据，userId={}", userId);
                                    }
                                }
                            }
                        }
                        if (response2 != null) {
                            if (0 != 0) {
                                try {
                                    response2.close();
                                } catch (Throwable th4) {
                                    th2.addSuppressed(th4);
                                }
                            } else {
                                response2.close();
                            }
                        }
                        executor.shutdown();
                    } catch (Throwable th5) {
                        if (response2 != null) {
                            if (th2 != null) {
                                try {
                                    response2.close();
                                } catch (Throwable th6) {
                                    th2.addSuppressed(th6);
                                }
                            } else {
                                response2.close();
                            }
                        }
                        throw th5;
                    }
                } catch (Exception e) {
                    log.error("SSE处理异常: ", e);
                    emitter.completeWithError(e);
                    executor.shutdown();
                }
            } catch (Throwable th7) {
                executor.shutdown();
                throw th7;
            }
        });
        emitter.onCompletion(() -> {
            log.info("SSE连接完成，userId={}", userId);
        });
        emitter.onTimeout(() -> {
            log.error("SSE连接超时，userId={}", userId);
        });
        emitter.onError(e -> {
            log.error("SSE错误，userId={}", userId, e);
        });
        return emitter;
    }

    /**
     * 根据消息列表发起 DeepSeek 流式问答。
     */
    public SseEmitter getAnswerStream(Integer userId, List<DeepSeekMessage> deepSeekMessageList) {
        return executeSseEmitter(userId, buildRequestBody(deepSeekMessageList));
    }

    /**
     * 根据单个问题发起 DeepSeek 流式问答。
     */
    public SseEmitter getAnswerStream(Integer userId, String question) {
        return executeSseEmitter(userId, buildRequestBody(question));
    }

    /**
     * 构造流式请求体。
     */
    private DeepSeekRequestModel buildRequestBody(List<DeepSeekMessage> deepSeekMessageList) {
        DeepSeekRequestModel requestBody = DeepSeekRequestModel.builder().model(this.API_MODEL).messages(deepSeekMessageList).stream(true).build();
        return requestBody;
    }

    /**
     * 将单个问题包装为 DeepSeek 用户消息。
     */
    private DeepSeekRequestModel buildRequestBody(String question) {
        List<DeepSeekMessage> deepSeekMessageList = new ArrayList<>();
        DeepSeekMessage message = DeepSeekMessage.builder().role(ClassicConstants.USER_MDC_KEY).content(question).build();
        deepSeekMessageList.add(message);
        return buildRequestBody(deepSeekMessageList);
    }

    /**
     * 从流式返回数据中提取增量内容。
     */
    private String extractDeltaContent(String data) throws Exception {
        try {
            DeepSeekResponse rn = JSON.parseObject(data, DeepSeekResponse.class);
            return rn.getChoices().get(0).getDelta().getContent();
        } catch (Exception e) {
            log.error("解析数据失败：{}", data, e);
            throw e;
        }
    }
}
