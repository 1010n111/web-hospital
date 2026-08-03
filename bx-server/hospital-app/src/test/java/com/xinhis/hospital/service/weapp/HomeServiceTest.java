package com.xinhis.hospital.service.weapp;

import cn.hutool.json.JSONUtil;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import javax.annotation.Resource;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author huangguochao
 * @date 2022/12/16 17:43
 * @apiNote
 */
@Slf4j
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.MOCK)
class HomeServiceTest {
    @Resource
    private HomeService homeService;

    /**
     * testData 方法。
     */
    @Test
    public void testData(){
        Object result = homeService.data(2);
        log.info(JSONUtil.toJsonStr(result));
    }

}
