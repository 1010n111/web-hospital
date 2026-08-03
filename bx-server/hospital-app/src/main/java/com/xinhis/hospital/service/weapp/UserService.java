package com.xinhis.hospital.service.weapp;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.util.StrUtil;
import com.alipay.api.response.AlipayUserInfoShareResponse;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.constant.Constants;
import com.xinhis.hospital.constant.UserSourceType;
import com.xinhis.hospital.core.Assert;
import com.xinhis.hospital.mapper.UserMapper;
import com.xinhis.hospital.model.User;
import com.xinhis.hospital.service.aliapp.AlipayCommerceMedicalService;
import com.xinhis.hospital.utils.RedisCache;
import com.xinhis.hospital.vo.app.UserControllerVO;
import me.chanjar.weixin.common.bean.WxOAuth2UserInfo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;
import org.springframework.util.DigestUtils;
import org.springframework.util.StringUtils;

import javax.annotation.Resource;
import java.util.Date;
import java.util.Objects;
import java.util.UUID;

@Service
public class UserService extends ServiceImpl<UserMapper, User> {
    private static final Logger log = LoggerFactory.getLogger(UserService.class);

    @Resource
    private RedisCache redisCache;

    @Autowired
    private AlipayCommerceMedicalService alipayCommerceMedicalService;

    private String getOpenIdRedisKey(String openid, String typeId) {
        String key = StrUtil.format("{}:{}:{}", Constants.OPEN_ID_KEY, typeId, openid);
        return key;
    }

    public User signIn(String openid, String typeId, String sessionKey) {
        int source;
        Assert.notNull(openid, "登录凭证不能为空");
        Assert.notNull(typeId, "登录类型不能为空");
        if ("weapp".equals(typeId)) {
            source = 2;
        } else if ("aliapp".equals(typeId)) {
            source = 3;
        } else if ("h5app".equals(typeId)) {
            source = 1;
        } else {
            throw new UsernameNotFoundException("无效登录类型");
        }
        if (StrUtil.isNotEmpty(sessionKey)) {
            this.redisCache.setCacheObject(getOpenIdRedisKey(openid, typeId), sessionKey);
        }
        User user = this.baseMapper.selectByOpenIdAndSource(openid, source);
        if (Objects.isNull(user)) {
            user = new User();
            AlipayUserInfoShareResponse alipayUserInfoShareResponse = null;
            user.setAvatar("");
            user.setCreateBy("");
            user.setCreateTime(new Date());
            user.setNickname("用户_" + (new Date().getTime() / 1000));
            if (source == 3) {
                try {
                    alipayUserInfoShareResponse = this.alipayCommerceMedicalService.userInfoShare(sessionKey);
                } catch (Exception ex) {
                    log.error("支付宝实名查询接口异常！", ex);
                }
            }
            if (alipayUserInfoShareResponse != null) {
                user.setNickname(alipayUserInfoShareResponse.getUserName());
                user.setAvatar(alipayUserInfoShareResponse.getAvatar());
            }
            user.setOpenid(openid);
            user.setUuid(createUUID(openid, Integer.valueOf(source)));
            user.setRegisterTime(new Date());
            user.setSex(1);
            user.setSource(Integer.valueOf(source));
            user.setStatus(0);
            user.setUpdateBy("");
            user.setUpdateTime(new Date());
            this.baseMapper.insert(user);
        } else if (!StringUtils.hasText(user.getUuid())) {
            user.setUuid(createUUID(openid, Integer.valueOf(UserSourceType.WxOfficialAccounts.getSourceId())));
            this.baseMapper.updateById(user);
        }
        return user;
    }

    private String createUUID(String platformId, Integer source) {
        String uuid = DigestUtils.md5DigestAsHex((platformId + source + UUID.randomUUID()).getBytes());
        if (!StringUtils.hasText(uuid)) {
            throw new UsernameNotFoundException("UUID生成失败！");
        }
        if (uuid.length() < 32) {
            uuid = String.format("%032s", uuid);
        }
        return uuid;
    }

    public void createByH5(String openId, WxOAuth2UserInfo wxMpUser) {
        String nickname = wxMpUser.getNickname();
        String headImgUrl = wxMpUser.getHeadImgUrl();
        Integer sex = wxMpUser.getSex();
        if (Objects.isNull(sex)) {
            sex = 1;
        }
        User user = this.baseMapper.selectByOpenIdAndSource(openId, UserSourceType.WxOfficialAccounts.getSourceId());
        if (Objects.isNull(user)) {
            User user2 = new User();
            user2.setUuid(createUUID(openId, Integer.valueOf(UserSourceType.WxOfficialAccounts.getSourceId())));
            user2.setAvatar(headImgUrl);
            user2.setCreateBy("");
            user2.setCreateTime(new Date());
            user2.setNickname(nickname);
            user2.setOpenid(openId);
            user2.setRegisterTime(new Date());
            user2.setSex(Integer.valueOf(sex.intValue() == 2 ? 1 : 0));
            user2.setSource(1);
            user2.setStatus(0);
            user2.setUpdateBy("");
            user2.setUpdateTime(new Date());
            this.baseMapper.insert(user2);
            return;
        }
        user.setAvatar(headImgUrl);
        if (!StringUtils.hasText(user.getUuid())) {
            user.setUuid(createUUID(openId, Integer.valueOf(UserSourceType.WxOfficialAccounts.getSourceId())));
        }
        user.setNickname(nickname);
        this.baseMapper.updateById(user);
    }

    public UserControllerVO.DetailRes detail(Integer userId) {
        Assert.notNull(userId, "用户ID参数不能为空");
        User user = this.baseMapper.selectById(userId);
        Assert.notNull(user, "用户信息未找到");
        UserControllerVO.DetailRes data = new UserControllerVO.DetailRes();
        BeanUtil.copyProperties(user, data);
        return data;
    }

    public String getSessionKey(String typeId, Integer userId) {
        User user = getById(userId);
        if (user != null) {
            return this.redisCache.getCacheObject(getOpenIdRedisKey(user.getOpenid(), typeId));
        }
        return null;
    }
}
