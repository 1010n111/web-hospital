package com.hospital.server.feign;

import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUtil;
import com.hospital.server.vo.ReqHisRisDetailVo;
import com.hospital.server.vo.ReqHisRisResultVo;
import com.hospital.server.vo.ReqHisSurveyDetailVo;
import com.hospital.server.vo.ReqHisSurveyVo;
import com.hospital.server.vo.RespHisRisResultVo;
import com.hospital.server.vo.RespHisSurveyVo;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Disabled;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import java.util.Date;
import java.util.List;

import static org.junit.jupiter.api.Assertions.assertNotNull;

/**
 * WrapperHisRemoteService manual probe tests.
 */
@Slf4j
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.MOCK)
public class WrapperHisRemoteServiceTest {

    private static final String MANUAL_TEST_CARD_NO = "REPLACE_WITH_MANUAL_TEST_CARD_NO";

    @Autowired
    private WrapperHisRemoteService wrapperHisRemoteService;

    @Test
    @Disabled("Manual probe only: calls live HIS and requires a non-production test card number.")
    public void getLisAndRisResultsManualProbe() {
        ReqHisSurveyVo lisParams = new ReqHisSurveyVo();
        lisParams.setCardNo(MANUAL_TEST_CARD_NO);
        lisParams.setBeginDate("20250101");
        lisParams.setEndDate(DateUtil.format(new Date(), DatePattern.PURE_DATE_PATTERN));
        lisParams.setPatientFrom(0);
        List<RespHisSurveyVo> lisResults = wrapperHisRemoteService.getLisResultsInfos(lisParams);
        log.info("manual HIS LIS result count:{}", lisResults.size());
        for (RespHisSurveyVo respHisSurveyVo : lisResults) {
            ReqHisSurveyDetailVo detailParams = new ReqHisSurveyDetailVo();
            detailParams.setInspectId(respHisSurveyVo.getInspectId());
            assertNotNull(wrapperHisRemoteService.getLisInfos(detailParams));
        }

        ReqHisRisResultVo risParams = new ReqHisRisResultVo();
        risParams.setCardNo(MANUAL_TEST_CARD_NO);
        risParams.setBeginDate("20250101");
        risParams.setEndDate(DateUtil.format(new Date(), DatePattern.PURE_DATE_PATTERN));
        risParams.setPatientFrom(0);
        List<RespHisRisResultVo> risResults = wrapperHisRemoteService.getRisInfoResults(risParams);
        log.info("manual HIS RIS result count:{}", risResults.size());
        for (RespHisRisResultVo respHisRisResultVo : risResults) {
            ReqHisRisDetailVo detailParams = new ReqHisRisDetailVo();
            detailParams.setCheckId(respHisRisResultVo.getCheckId());
            assertNotNull(wrapperHisRemoteService.getRisDetail(detailParams));
        }
    }
}
