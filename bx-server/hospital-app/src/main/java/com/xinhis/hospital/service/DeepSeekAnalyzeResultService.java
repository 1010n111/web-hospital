package com.xinhis.hospital.service;

import com.alibaba.fastjson.JSONObject;
import com.xinhis.hospital.config.QuestionConfig;
import com.xinhis.hospital.deepseek.client.DeepSeekSpringClient;
import com.xinhis.hospital.feign.WrapperHisRemoteService;
import com.xinhis.hospital.utils.RedisCache;
import com.xinhis.hospital.vo.ReqHisRisDetailVo;
import com.xinhis.hospital.vo.ReqHisSurveyDetailVo;
import com.xinhis.hospital.vo.RespHisRisDetailVo;
import com.xinhis.hospital.vo.RespHisSurveyDetailVo;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.util.List;

@Service
@Slf4j
@RequiredArgsConstructor
public class DeepSeekAnalyzeResultService {
    /**
     * 检查
     */
    private static final String TEST_RESULT = "test_result";
    /**
     * 检验
     */
    private static final String CHECK_RESULT = "check_result";
    private static final String REDIS_KEY = "DeepSeekAnalyzeResult-";

    private final DeepSeekSpringClient deepSeekSpringClient;
    private final QuestionConfig questionConfig;
    private final WrapperHisRemoteService wrapperHisRemoteService;
    private final RedisCache redisCache;

    public String analyzeResult(String inspectId, String type) {
        validateInspectId(inspectId);
        validateType(type);
        log.info("DeepSeek analyze result start, inspectId:{}, type:{}", inspectId, type);

        String key = REDIS_KEY + type + "-" + inspectId;
        if (!redisCache.keys(key).isEmpty()) {
            return redisCache.getCacheObject(key);
        }

        String hisResult = loadHisResult(inspectId, type);
        String question = buildQuestion(hisResult);
        try {
            String answer = deepSeekSpringClient.getAnswer(question);
            log.info("DeepSeek analyze result success, inspectId:{}, type:{}, hisResultLength:{}", inspectId, type, hisResult.length());

            redisCache.setCacheObject(key, answer);
            redisCache.expire(key, 7200);
            return answer;
        } catch (IOException e) {
            log.warn("DeepSeek analyze result request failed, inspectId:{}, type:{}", inspectId, type, e);
            throw new RuntimeException("DeepSeek分析结果请求异常", e);
        }
    }

    private void validateInspectId(String inspectId) {
        if (inspectId == null || inspectId.trim().isEmpty()) {
            throw new IllegalArgumentException("inspectId不能为空");
        }
    }

    private void validateType(String type) {
        if (!TEST_RESULT.equalsIgnoreCase(type) && !CHECK_RESULT.equalsIgnoreCase(type)) {
            throw new IllegalArgumentException("type参数错误");
        }
    }

    private String loadHisResult(String inspectId, String type) {
        if (TEST_RESULT.equalsIgnoreCase(type)) {
            return loadRisDetail(inspectId);
        }
        return loadLisDetails(inspectId);
    }

    private String loadRisDetail(String inspectId) {
        ReqHisRisDetailVo params = new ReqHisRisDetailVo();
        params.setCheckId(inspectId);
        try {
            RespHisRisDetailVo detail = wrapperHisRemoteService.getRisDetail(params);
            return JSONObject.toJSONString(detail);
        } catch (Exception e) {
            log.warn("RIS detail HIS query failed, inspectId:{}, type:{}", inspectId, TEST_RESULT, e);
            throw new RuntimeException("检查结果详情查询HIS异常", e);
        }
    }

    private String loadLisDetails(String inspectId) {
        ReqHisSurveyDetailVo params = new ReqHisSurveyDetailVo();
        params.setInspectId(inspectId);
        try {
            List<RespHisSurveyDetailVo> list = wrapperHisRemoteService.getLisInfos(params);
            return JSONObject.toJSONString(list);
        } catch (Exception e) {
            log.warn("LIS detail HIS query failed, inspectId:{}, type:{}", inspectId, CHECK_RESULT, e);
            throw new RuntimeException("检验结果详情查询HIS异常", e);
        }
    }

    private String buildQuestion(String hisResult) {
        // DeepSeek needs the configured analysis instruction followed by raw HIS result details.
        return questionConfig.getMessage() + "\n" + hisResult;
    }
}
