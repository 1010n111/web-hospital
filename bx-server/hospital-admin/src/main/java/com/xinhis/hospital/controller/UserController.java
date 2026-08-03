package com.xinhis.hospital.controller;

import lombok.RequiredArgsConstructor;
import com.xinhis.hospital.base.BaseController;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.model.User;
import com.xinhis.hospital.service.UserService;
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
