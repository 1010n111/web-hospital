package com.xinhis.hospital.controller;

import com.xinhis.hospital.config.security.User;
import com.xinhis.hospital.config.servlet.RequestHelper;
import com.xinhis.hospital.config.servlet.ResponseHelper;
import com.xinhis.hospital.core.PaginationResult;
import com.xinhis.hospital.core.SecurityUtils;
import com.xinhis.hospital.model.Message;
import com.xinhis.hospital.model.vo.SendMessageVO;
import com.xinhis.hospital.service.weapp.MessageService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class MessageController {
    private static final Logger log = LoggerFactory.getLogger(MessageController.class);
    private final MessageService messageService;

    public MessageController(MessageService messageService) {
        this.messageService = messageService;
    }

    /**
     * 查询当前用户消息列表。
     */
    @GetMapping({"/api/message/list"})
    public Object list(RequestHelper request) {
        Integer pageIndex = request.getPageIndex();
        User user = SecurityUtils.getAuthenticationUser();
        Integer type = request.getInteger("type", 1);
        log.info("请求/api/message/list，userId:{}，pageIndex:{}，type:{}", user.getUserId(), pageIndex, type);
        PaginationResult<Message> data = this.messageService.list(user.getUserId(), pageIndex, type);
        return ResponseHelper.succeed().data(data);
    }

    /**
     * 查询消息详情。
     */
    @GetMapping({"/api/message/detail"})
    public Object detail(RequestHelper request) {
        Integer id = request.getInteger("id", null);
        log.info("请求/api/message/detail，id:{}", id);
        Message message = this.messageService.detail(id);
        log.info("消息详情查询完成，id:{}", id);
        return ResponseHelper.succeed().data(message);
    }

    /**
     * 发送模板消息。
     */
    @PostMapping({"/api/message/template/send"})
    public Object sendTemplateMessage(@RequestBody SendMessageVO requestParam) {
        log.info("请求/api/message/template/send");
        Boolean result = this.messageService.sendTemplateMessage(requestParam);
        log.info("模板消息发送完成，result:{}", result);
        return ResponseHelper.succeed().data(result);
    }
}
