package com.hospital.server.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.mapper.UserMapper;
import com.hospital.server.model.User;
import com.hospital.server.utils.PageUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.stereotype.Service;

/**
 * 用户信息服务。
 *
 * <p>提供用户基础分页查询等通用能力，供后台模块复用。</p>
 */
@Service
public class UserService extends ServiceImpl<UserMapper, User> {
    /**
     * 分页查询用户列表。
     *
     * @param t 查询条件，当前预留扩展使用
     * @return 用户分页数据
     */
    /* JADX WARN: Multi-variable type inference failed */
    public TableDataInfo getUserPageInfo(User t) {
        LambdaQueryWrapper<User> lqw = new LambdaQueryWrapper<User>()
                .like(t != null && StringUtils.isNotBlank(t.getNickname()), User::getNickname, t.getNickname())
                .orderByDesc(User::getId);
        return PageUtils.buildDataInfo((Page) this.baseMapper.selectPage(PageUtils.buildPage(), lqw));
    }
}
