package com.hospital.server.controller;

import com.hospital.server.base.AjaxResult;
import com.hospital.server.service.DeepSeekAnalyzeResultService;
import lombok.Data;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
@Slf4j
@RequiredArgsConstructor
public class DeepSeekAnalyzeResultController {

    private final DeepSeekAnalyzeResultService deepSeekAnalyzeResultService;

    @PostMapping("/api/deepseek/analyzeResult")
    public AjaxResult analyzeResult(@RequestBody(required = false) AnalyzeResult analyzeResult) {
        String inspectId = analyzeResult == null ? null : analyzeResult.getInspectId();
        String type = analyzeResult == null ? null : analyzeResult.getType();
        log.info("DeepSeek analyze result request, inspectId:{}, type:{}", inspectId, type);
        return AjaxResult.success(deepSeekAnalyzeResultService.analyzeResult(inspectId, type));
    }

    @Data
    public static class AnalyzeResult {
        private String inspectId;
        private String type;
    }
}
