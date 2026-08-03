package com.hospital.server.service;

import com.hospital.server.config.QuestionConfig;
import com.hospital.server.deepseek.client.DeepSeekSpringClient;
import com.hospital.server.feign.WrapperHisRemoteService;
import com.hospital.server.utils.RedisCache;
import com.hospital.server.vo.ReqHisRisDetailVo;
import com.hospital.server.vo.ReqHisSurveyDetailVo;
import com.hospital.server.vo.RespHisRisDetailVo;
import com.hospital.server.vo.RespHisSurveyDetailVo;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.io.IOException;
import java.util.Collections;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class DeepSeekAnalyzeResultServiceTest {

    @Mock
    private DeepSeekSpringClient deepSeekSpringClient;
    @Mock
    private QuestionConfig questionConfig;
    @Mock
    private WrapperHisRemoteService wrapperHisRemoteService;
    @Mock
    private RedisCache redisCache;

    private DeepSeekAnalyzeResultService service;

    @BeforeEach
    void setUp() {
        service = new DeepSeekAnalyzeResultService(deepSeekSpringClient, questionConfig, wrapperHisRemoteService, redisCache);
    }

    @Test
    void analyzeResultLoadsRisDetailForTestResultAndSendsPrompt() throws IOException {
        RespHisRisDetailVo detail = new RespHisRisDetailVo();
        detail.setCheckId("ris-001");
        detail.setCheckName("ultrasound");
        when(wrapperHisRemoteService.getRisDetail(any(ReqHisRisDetailVo.class))).thenReturn(detail);
        when(questionConfig.getMessage()).thenReturn("question-prefix");
        when(deepSeekSpringClient.getAnswer(anyString())).thenReturn("deepseek-answer");

        String answer = service.analyzeResult("ris-001", "test_result");

        assertEquals("deepseek-answer", answer);
        ArgumentCaptor<ReqHisRisDetailVo> requestCaptor = ArgumentCaptor.forClass(ReqHisRisDetailVo.class);
        verify(wrapperHisRemoteService).getRisDetail(requestCaptor.capture());
        assertEquals("ris-001", requestCaptor.getValue().getCheckId());
        verify(wrapperHisRemoteService, never()).getLisInfos(any(ReqHisSurveyDetailVo.class));
        ArgumentCaptor<String> promptCaptor = ArgumentCaptor.forClass(String.class);
        verify(deepSeekSpringClient).getAnswer(promptCaptor.capture());
        assertTrue(promptCaptor.getValue().startsWith("question-prefix\n"));
        assertTrue(promptCaptor.getValue().contains("\"checkId\":\"ris-001\""));
    }

    @Test
    void analyzeResultLoadsLisDetailsForCheckResultAndSendsPrompt() throws IOException {
        RespHisSurveyDetailVo detail = new RespHisSurveyDetailVo();
        detail.reportId = "lis-001";
        detail.itemName = "blood routine";
        when(wrapperHisRemoteService.getLisInfos(any(ReqHisSurveyDetailVo.class))).thenReturn(Collections.singletonList(detail));
        when(questionConfig.getMessage()).thenReturn("question-prefix");
        when(deepSeekSpringClient.getAnswer(anyString())).thenReturn("deepseek-answer");

        String answer = service.analyzeResult("lis-001", "check_result");

        assertEquals("deepseek-answer", answer);
        ArgumentCaptor<ReqHisSurveyDetailVo> requestCaptor = ArgumentCaptor.forClass(ReqHisSurveyDetailVo.class);
        verify(wrapperHisRemoteService).getLisInfos(requestCaptor.capture());
        assertEquals("lis-001", requestCaptor.getValue().getInspectId());
        verify(wrapperHisRemoteService, never()).getRisDetail(any(ReqHisRisDetailVo.class));
        ArgumentCaptor<String> promptCaptor = ArgumentCaptor.forClass(String.class);
        verify(deepSeekSpringClient).getAnswer(promptCaptor.capture());
        assertTrue(promptCaptor.getValue().startsWith("question-prefix\n"));
        assertTrue(promptCaptor.getValue().contains("\"reportId\":\"lis-001\""));
    }

    @Test
    void analyzeResultRejectsBlankInspectIdBeforeCallingHis() throws IOException {
        IllegalArgumentException exception = assertThrows(IllegalArgumentException.class,
                () -> service.analyzeResult(" ", "check_result"));

        assertEquals("inspectId不能为空", exception.getMessage());
        verify(wrapperHisRemoteService, never()).getLisInfos(any(ReqHisSurveyDetailVo.class));
        verify(wrapperHisRemoteService, never()).getRisDetail(any(ReqHisRisDetailVo.class));
        verify(deepSeekSpringClient, never()).getAnswer(anyString());
    }

    @Test
    void analyzeResultRejectsUnsupportedTypeBeforeCallingHis() throws IOException {
        IllegalArgumentException exception = assertThrows(IllegalArgumentException.class,
                () -> service.analyzeResult("inspect-001", "unknown"));

        assertEquals("type参数错误", exception.getMessage());
        verify(wrapperHisRemoteService, never()).getLisInfos(any(ReqHisSurveyDetailVo.class));
        verify(wrapperHisRemoteService, never()).getRisDetail(any(ReqHisRisDetailVo.class));
        verify(deepSeekSpringClient, never()).getAnswer(anyString());
    }

    @Test
    void analyzeResultWrapsDeepSeekIoExceptionWithContext() throws IOException {
        when(wrapperHisRemoteService.getLisInfos(any(ReqHisSurveyDetailVo.class))).thenReturn(Collections.emptyList());
        when(questionConfig.getMessage()).thenReturn("question-prefix");
        when(deepSeekSpringClient.getAnswer(anyString())).thenThrow(new IOException("network"));

        RuntimeException exception = assertThrows(RuntimeException.class,
                () -> service.analyzeResult("lis-001", "check_result"));

        assertEquals("DeepSeek分析结果请求异常", exception.getMessage());
    }
}
