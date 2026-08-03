package com.hospital.server.config.security;

import cn.binarywang.wx.miniapp.api.WxMaService;
import cn.binarywang.wx.miniapp.bean.WxMaJscode2SessionResult;
import com.alipay.api.AlipayApiException;
import com.alipay.api.AlipayClient;
import com.alipay.api.request.AlipaySystemOauthTokenRequest;
import com.alipay.api.response.AlipaySystemOauthTokenResponse;
import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.hospital.server.core.Constants;
import com.hospital.server.core.ServiceException;
import com.hospital.server.core.StringHelper;
import com.hospital.server.mapper.HospitalMapper;
import com.hospital.server.model.Hospital;
import com.hospital.server.service.weapp.UserService;
import com.hospital.server.utils.RedisCache;
import io.jsonwebtoken.Claims;
import me.chanjar.weixin.common.error.WxErrorException;
import org.apache.commons.lang3.StringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Lazy;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.Collections;
import java.util.Objects;

@Service
public class UserDetailsServiceImpl implements UserDetailsService {
    private static final Logger log = LoggerFactory.getLogger(UserDetailsServiceImpl.class);
    private final WxMaService wxMaService;
    private final UserService userService;
    private final HospitalMapper hospitalMapper;

    @Autowired
    private RedisCache redisCache;

    @Resource
    @Lazy
    private AlipayClient alipayClient;

    public UserDetailsServiceImpl(WxMaService wxMaService, UserService userService, HospitalMapper hospitalMapper) {
        this.wxMaService = wxMaService;
        this.userService = userService;
        this.hospitalMapper = hospitalMapper;
    }

    @Override // org.springframework.security.core.userdetails.UserDetailsService
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        String sessionKey;
        String openid;
        if (StringUtils.isBlank(username)) {
            log.warn("登录失败：用户名为空");
            throw new UsernameNotFoundException("登录失败[1]，无凭证");
        }
        try {
            log.info("开始解析登录凭证");
            ObjectMapper jsonMapper = new ObjectMapper();
            jsonMapper.configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
            SignInUserName signInUserName = jsonMapper.readValue(username, SignInUserName.class);
            String code = signInUserName.getCode();
            String typeId = signInUserName.getTypeId();
            log.info("登录类型:{}", typeId);

            if ("weapp".equals(typeId)) {
                try {
                    // 微信小程序登录：使用临时 code 换取 openid/sessionKey，code 不写入日志。
                    log.info("调用微信登录接口");
                    WxMaJscode2SessionResult jscode2SessionResult = this.wxMaService.jsCode2SessionInfo(code);
                    sessionKey = jscode2SessionResult.getSessionKey();
                    openid = jscode2SessionResult.getOpenid();
                    log.info("微信登录成功");
                } catch (WxErrorException e) {
                    log.error("微信登陆失败，返回结果异常", e);
                    throw new UsernameNotFoundException("登陆失败[3]，微信登陆失败");
                }
            } else if ("aliapp".equals(typeId)) {
                AlipaySystemOauthTokenRequest request = new AlipaySystemOauthTokenRequest();
                request.setGrantType("authorization_code");
                request.setCode(code);
                // 支付宝小程序登录：使用授权 code 换取 userId/accessToken，敏感返回值不写入日志。
                log.info("调用支付宝小程序登录接口");
                try {
                    AlipaySystemOauthTokenResponse response = this.alipayClient.execute(request);
                    if (!response.isSuccess()) {
                        log.error("支付宝小程序登录失败，subCode:{}，subMsg:{}", response.getSubCode(), response.getSubMsg());
                        throw new UsernameNotFoundException("支付宝小程序登录失败");
                    }
                    log.info("支付宝小程序登录成功");
                    openid = response.getUserId();
                    sessionKey = response.getAccessToken();
                } catch (AlipayApiException e2) {
                    log.error("支付宝小程序登录返回结果异常", e2);
                    throw new UsernameNotFoundException("登录失败[3]，无效登录方式 aliapp");
                }
            } else if ("h5app".equals(typeId)) {
                // H5 登录沿用入参作为 openid，不在日志中输出原始标识。
                log.info("H5登录");
                openid = code;
                sessionKey = "";
            } else {
                log.warn("无效登录方式: {}", typeId);
                throw new UsernameNotFoundException("登录失败[3]，无效登录方式 unknown");
            }

            log.info("执行用户signIn逻辑，typeId:{}", typeId);
            com.hospital.server.model.User user = this.userService.signIn(openid, typeId, sessionKey);
            Integer userId = user.getId();

            Hospital hospital = this.hospitalMapper.selectHospital();
            Integer hospitalId = 0;
            if (Objects.nonNull(hospital)) {
                hospitalId = hospital.getId();
            }

            UserDetails userDetails = User.builders()
                    .accountExpired(false)
                    .accountLocked(false)
                    .disabled(false)
                    .credentialsExpired(false)
                    .authorities(Collections.emptyList())
                    .username(openid)
                    .password(String.format("{noop}%s", typeId))
                    .openid(openid)
                    .sessionKey(sessionKey)
                    .userId(userId)
                    .typeId(typeId)
                    .hospitalId(hospitalId)
                    .uuid(user.getUuid())
                    .build();

            log.info("登录成功，构建UserDetails完成，typeId:{}，hospitalId:{}", typeId, hospitalId);
            return userDetails;
        } catch (UsernameNotFoundException e) {
            // 重新抛出已知的业务异常，避免被下面的通用 catch 捕获导致日志信息丢失
            throw e;
        } catch (Exception e3) {
            log.error("登录处理发生未知异常", e3);
            throw new UsernameNotFoundException("登陆失败[2]，无凭证");
        }
    }

    public UserDetails loadUserByToken(String authToken) {
        // 从 JWT claims 恢复登录用户，仅在 Redis 中校验 uuid 绑定状态，不输出 token 或 claims。
        Claims claims = JWTTokenHelper.parseToken(authToken);
        if (claims != null) {
            Integer userId = Objects.nonNull(claims.get("a")) ? StringHelper.toInteger(claims.get("a").toString()) : null;
            Integer hospitalId = Objects.nonNull(claims.get("d")) ? StringHelper.toInteger(claims.get("d").toString()) : null;
            String openid = Objects.isNull(claims.get("b")) ? "" : claims.get("b").toString();
            String sessionKey = Objects.isNull(claims.get("f")) ? "" : claims.get("f").toString();
            String typeId = Objects.isNull(claims.get("c")) ? "" : claims.get("c").toString();
            String uuid = Objects.isNull(claims.get(Constants.JWT_CLAIM_UUID)) ? "" : claims.get(Constants.JWT_CLAIM_UUID).toString();
            if (!org.springframework.util.StringUtils.hasText(uuid)) {
                log.warn("JWT登录态缺少uuid");
                throw ServiceException.newInstance("当前用户未登录401！", null).code(401);
            }
            Object userIdCache = this.redisCache.getCacheObject("jwt-token:" + uuid);
            if (!org.springframework.util.StringUtils.hasText(uuid) || userIdCache == null) {
                log.warn("JWT登录态缓存不存在");
                throw ServiceException.newInstance("当前用户未登录！", null).code(401);
            }
            log.debug("JWT登录态恢复成功，typeId:{}", typeId);
            return User.builders().accountExpired(false).accountLocked(false).disabled(false).credentialsExpired(false).authorities(Collections.emptyList()).username(openid).password(String.format("{noop}%s", typeId)).openid(openid).typeId(typeId).sessionKey(sessionKey).userId(userId).hospitalId(hospitalId).uuid(uuid).build();
        }
        log.warn("JWT解析失败，无法恢复登录态");
        return null;
    }

    public static class SignInUserName {
        private String code;
        private String typeId;

        public boolean equals(final Object o) {
            if (o == this) {
                return true;
            }
            if (!(o instanceof SignInUserName)) {
                return false;
            }
            SignInUserName other = (SignInUserName) o;
            if (!other.canEqual(this)) {
                return false;
            }
            Object this$code = getCode();
            Object other$code = other.getCode();
            if (this$code == null) {
                if (other$code != null) {
                    return false;
                }
            } else if (!this$code.equals(other$code)) {
                return false;
            }
            Object this$typeId = getTypeId();
            Object other$typeId = other.getTypeId();
            return Objects.equals(this$typeId, other$typeId);
        }

        protected boolean canEqual(final Object other) {
            return other instanceof SignInUserName;
        }

        public int hashCode() {
            Object $code = getCode();
            int result = (59) + ($code == null ? 43 : $code.hashCode());
            Object $typeId = getTypeId();
            return (result * 59) + ($typeId == null ? 43 : $typeId.hashCode());
        }

        public String toString() {
            return "UserDetailsServiceImpl.SignInUserName(code=" + getCode() + ", typeId=" + getTypeId() + ")";
        }

        public String getCode() {
            return this.code;
        }

        public void setCode(final String code) {
            this.code = code;
        }

        public String getTypeId() {
            return this.typeId;
        }

        public void setTypeId(final String typeId) {
            this.typeId = typeId;
        }
    }
}
