package com.hospital.server.controller;

import com.hospital.server.config.servlet.RequestHelper;
import com.hospital.server.config.servlet.ResponseHelper;
import com.hospital.server.core.PaginationResult;
import com.hospital.server.core.SecurityUtils;
import com.hospital.server.model.Questionnaire;
import com.hospital.server.service.weapp.QuestionnaireService;
import com.hospital.server.vo.app.QuestionnaireControllerVO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class QuestionnaireController {
    private static final Logger log = LoggerFactory.getLogger(QuestionnaireController.class);
    private final QuestionnaireService questionnaireService;

    public QuestionnaireController(QuestionnaireService questionnaireService) {
        this.questionnaireService = questionnaireService;
    }

    /**
     * 查询问卷列表。
     */
    @GetMapping({"/api/questionnaire/list"})
    public Object list(RequestHelper request) {
        Integer pageIndex = request.getPageIndex();
        log.info("请求/api/questionnaire/list，pageIndex:{}", pageIndex);
        PaginationResult<Questionnaire> data = this.questionnaireService.questionnaireList(pageIndex);
        log.info("问卷列表查询完成，pageIndex:{}", pageIndex);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询问卷详情。
     */
    @GetMapping({"/api/questionnaire/detail"})
    public Object detail(RequestHelper request) {
        Integer id = request.getInteger("id", null);
        Integer userId = SecurityUtils.getAuthenticationUser().getUserId();
        log.info("请求/api/questionnaire/detail，userId:{}，id:{}", userId, id);
        QuestionnaireControllerVO.DetailRes data = this.questionnaireService.detail(id, userId);
        log.info("问卷详情查询完成，userId:{}，id:{}", userId, id);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 提交问卷答案。
     */
    @PostMapping({"/api/questionnaire/answer"})
    public Object answer(@RequestBody QuestionnaireControllerVO.AnswerReq dto) {
        Integer userId = SecurityUtils.getAuthenticationUser().getUserId();
        log.info("请求/api/questionnaire/answer，userId:{}", userId);
        this.questionnaireService.answer(userId, dto);
        log.info("问卷答案提交完成，userId:{}", userId);
        return ResponseHelper.succeed();
    }
}
