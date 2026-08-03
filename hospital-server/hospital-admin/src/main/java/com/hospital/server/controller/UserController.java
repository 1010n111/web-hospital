package com.hospital.server.controller;

import lombok.RequiredArgsConstructor;
import com.hospital.server.base.BaseController;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.model.User;
import com.hospital.server.service.UserService;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 用户信息查询接口。
 */
@RequestMapping({"/t/user"})
@RestController
@RequiredArgsConstructor
public class UserController extends BaseController {

    private final UserService userService;

    /**
     * 查询用户列表。
     */
    @RequestMapping({"/list"})
    @PreAuthorize("@ss.hasPermi('t:user:list')")
    public TableDataInfo list(User user) {
        return this.userService.getUserPageInfo(user);
    }
}
