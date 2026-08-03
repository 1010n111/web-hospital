package com.hospital.server.service.weapp;

import cn.hutool.json.JSONUtil;
import com.hospital.server.feign.WrapperCloudFileRemoteService;
import com.hospital.server.model.vo.CloudFileReportVO;
import com.hospital.server.vo.GlobalStudyVo;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author huangguochao
 * @date 2022/6/1 11:04 PM
 * @apiNote
 */
@Slf4j
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.MOCK)
class HealthReportServiceTest {
    @Autowired
    private HealthReportService healthReportService;
    @Autowired
    private WrapperCloudFileRemoteService cloudFileRemoteService;

    @Test
    void getCheckReportList() {
        List<CloudFileReportVO> list = healthReportService.getCheckReportList(Integer.valueOf("27"), 20);
        System.out.println(JSONUtil.toJsonStr(list));
    }

    @Test
    void testCloudFileRemote(){
        List<GlobalStudyVo> resultList = cloudFileRemoteService.getByIDCard("41048219910929676X");
        System.out.println(JSONUtil.toJsonStr(resultList));
    }
}
