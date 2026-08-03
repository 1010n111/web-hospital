package com.hospital.server.controller;

import com.hospital.server.config.security.User;
import com.hospital.server.config.servlet.ResponseHelper;
import com.hospital.server.core.SecurityUtils;
import com.hospital.server.service.weapp.UserService;
import com.hospital.server.vo.app.UserControllerVO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class UserController {
    private static final Logger log = LoggerFactory.getLogger(UserController.class);
    private final UserService userService;

    public UserController(UserService userService) {
        this.userService = userService;
    }

    /**
     * 查询当前登录用户详情。
     */
    @GetMapping({"/api/user/detail"})
    public Object detail() {
        User user = SecurityUtils.getAuthenticationUser();
        Integer userId = user.getUserId();
        log.info("请求/api/user/detail，userId:{}", userId);
        UserControllerVO.DetailRes data = this.userService.detail(userId);
        log.info("用户详情查询完成，userId:{}", userId);
        return ResponseHelper.succeed().data(data);
    }
}
