package com.xinhis.hospital.interceptor;

import cn.hutool.core.lang.Validator;
import com.alibaba.fastjson.JSONObject;
import com.xinhis.hospital.constant.Constants;
import com.xinhis.hospital.filter.RepeatedlyRequestWrapper;
import com.xinhis.hospital.utils.HttpHelper;
import com.xinhis.hospital.utils.RedisCache;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import javax.servlet.http.HttpServletRequest;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;

/**
 * 基于同一 URL 和请求参数的重复提交判断实现。
 *
 * <p>判定维度为：同一 token/URI、同一请求参数、同一时间窗口。这里会读取
 * 包装后的请求体或参数映射，但不会把明文请求体写入日志。</p>
 */
@Component
public class SameUrlDataInterceptor extends RepeatSubmitInterceptor {

    public final String REPEAT_PARAMS = "repeatParams";
    public final String REPEAT_TIME = "repeatTime";
    @Value("${token.header}")
    private String header;
    @Autowired
    private RedisCache redisCache;
    private int intervalTime = 10;

    public void setIntervalTime(int intervalTime) {
        this.intervalTime = intervalTime;
    }

    @Override // com.xinhis.hospital.interceptor.RepeatSubmitInterceptor
    public boolean isRepeatSubmit(HttpServletRequest request) {
        // 重复提交以“同一 token/URI + 同一请求参数 + 时间窗口”判定，避免记录请求体明文日志。
        String nowParams = "";
        if (request instanceof RepeatedlyRequestWrapper) {
            RepeatedlyRequestWrapper repeatedlyRequest = (RepeatedlyRequestWrapper) request;
            nowParams = HttpHelper.getBodyString(repeatedlyRequest);
        }
        if (Validator.isEmpty(nowParams)) {
            nowParams = JSONObject.toJSONString(request.getParameterMap());
        }
        HashMap map = new HashMap();
        map.put("repeatParams", nowParams);
        map.put("repeatTime", Long.valueOf(System.currentTimeMillis()));
        String url = request.getRequestURI();
        String submitKey = request.getHeader(this.header);
        if (Validator.isEmpty(submitKey)) {
            submitKey = url;
        }
        String cacheRepeatKey = Constants.REPEAT_SUBMIT_KEY + submitKey;
        Object sessionObj = this.redisCache.getCacheObject(cacheRepeatKey);
        if (sessionObj != null) {
            Map<String, Object> sessionMap = (Map) sessionObj;
            if (sessionMap.containsKey(url)) {
                Map<String, Object> preDataMap = (Map) sessionMap.get(url);
                if (compareParams(map, preDataMap) && compareTime(map, preDataMap)) {
                    return true;
                }
            }
        }
        HashMap map2 = new HashMap();
        map2.put(url, map);
        this.redisCache.setCacheObject(cacheRepeatKey, map2, Integer.valueOf(this.intervalTime), TimeUnit.SECONDS);
        return false;
    }

    private boolean compareParams(Map<String, Object> nowMap, Map<String, Object> preMap) {
        String nowParams = (String) nowMap.get("repeatParams");
        String preParams = (String) preMap.get("repeatParams");
        return nowParams.equals(preParams);
    }

    private boolean compareTime(Map<String, Object> nowMap, Map<String, Object> preMap) {
        long time1 = ((Long) nowMap.get("repeatTime")).longValue();
        long time2 = ((Long) preMap.get("repeatTime")).longValue();
        return time1 - time2 < this.intervalTime * 1000L;
    }
}
