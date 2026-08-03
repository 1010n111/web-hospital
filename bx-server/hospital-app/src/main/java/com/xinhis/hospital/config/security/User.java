package com.xinhis.hospital.config.security;

import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.AuthorityUtils;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.util.Assert;

import java.util.*;
import java.util.function.Function;

/**
 * Spring Security 用户对象扩展，保存小程序登录态和业务用户标识。
 */
public class User extends org.springframework.security.core.userdetails.User {
    /** 第三方平台用户标识，禁止直接输出到日志。 */
    private String openid;

    /** 登录来源类型，如 weapp、aliapp、h5app。 */
    private String typeId;

    /** 第三方平台会话凭证，禁止直接输出到日志。 */
    private String sessionKey;

    /** 本系统用户ID。 */
    private Integer userId;

    /** 当前医院ID。 */
    private Integer hospitalId;

    /** JWT 登录态绑定标识，禁止直接输出到日志。 */
    private String uuid;

    public User(String username, String password, Collection<? extends GrantedAuthority> authorities) {
        super(username, password, authorities);
    }

    public User(String username, String password, boolean enabled, boolean accountNonExpired, boolean credentialsNonExpired, boolean accountNonLocked, Collection<? extends GrantedAuthority> authorities, Integer userId, String sessionKey, String typeId, String openid, Integer hospitalId, String uuid) {
        super(username, password, enabled, accountNonExpired, credentialsNonExpired, accountNonLocked, authorities);
        this.userId = userId;
        this.sessionKey = sessionKey;
        this.typeId = typeId;
        this.openid = openid;
        this.hospitalId = hospitalId;
        this.uuid = uuid;
    }

    public static UserBuilder builders() {
        return new UserBuilder();
    }

    @Override // org.springframework.security.core.userdetails.User
    public boolean equals(final Object o) {
        if (o == this) {
            return true;
        }
        if (!(o instanceof User)) {
            return false;
        }
        User other = (User) o;
        if (!other.canEqual(this)) {
            return false;
        }
        Object this$openid = getOpenid();
        Object other$openid = other.getOpenid();
        if (this$openid == null) {
            if (other$openid != null) {
                return false;
            }
        } else if (!this$openid.equals(other$openid)) {
            return false;
        }
        Object this$typeId = getTypeId();
        Object other$typeId = other.getTypeId();
        if (this$typeId == null) {
            if (other$typeId != null) {
                return false;
            }
        } else if (!this$typeId.equals(other$typeId)) {
            return false;
        }
        Object this$sessionKey = getSessionKey();
        Object other$sessionKey = other.getSessionKey();
        if (this$sessionKey == null) {
            if (other$sessionKey != null) {
                return false;
            }
        } else if (!this$sessionKey.equals(other$sessionKey)) {
            return false;
        }
        Object this$userId = getUserId();
        Object other$userId = other.getUserId();
        if (this$userId == null) {
            if (other$userId != null) {
                return false;
            }
        } else if (!this$userId.equals(other$userId)) {
            return false;
        }
        Object this$hospitalId = getHospitalId();
        Object other$hospitalId = other.getHospitalId();
        if (this$hospitalId == null) {
            if (other$hospitalId != null) {
                return false;
            }
        } else if (!this$hospitalId.equals(other$hospitalId)) {
            return false;
        }
        Object this$uuid = getUuid();
        Object other$uuid = other.getUuid();
        return Objects.equals(this$uuid, other$uuid);
    }

    protected boolean canEqual(final Object other) {
        return other instanceof User;
    }

    @Override // org.springframework.security.core.userdetails.User
    public int hashCode() {
        Object $openid = getOpenid();
        int result = (59) + ($openid == null ? 43 : $openid.hashCode());
        Object $typeId = getTypeId();
        int result2 = (result * 59) + ($typeId == null ? 43 : $typeId.hashCode());
        Object $sessionKey = getSessionKey();
        int result3 = (result2 * 59) + ($sessionKey == null ? 43 : $sessionKey.hashCode());
        Object $userId = getUserId();
        int result4 = (result3 * 59) + ($userId == null ? 43 : $userId.hashCode());
        Object $hospitalId = getHospitalId();
        int result5 = (result4 * 59) + ($hospitalId == null ? 43 : $hospitalId.hashCode());
        Object $uuid = getUuid();
        return (result5 * 59) + ($uuid == null ? 43 : $uuid.hashCode());
    }

    @Override // org.springframework.security.core.userdetails.User
    public String toString() {
        // 注意：该方法包含敏感字段，业务日志中不要直接打印 User 对象。
        return "User(openid=" + getOpenid() + ", typeId=" + getTypeId() + ", sessionKey=" + getSessionKey() + ", userId=" + getUserId() + ", hospitalId=" + getHospitalId() + ", uuid=" + getUuid() + ")";
    }

    public String getOpenid() {
        return this.openid;
    }

    public void setOpenid(final String openid) {
        this.openid = openid;
    }

    public String getTypeId() {
        return this.typeId;
    }

    public void setTypeId(final String typeId) {
        this.typeId = typeId;
    }

    public String getSessionKey() {
        return this.sessionKey;
    }

    public void setSessionKey(final String sessionKey) {
        this.sessionKey = sessionKey;
    }

    public Integer getUserId() {
        return this.userId;
    }

    public void setUserId(final Integer userId) {
        this.userId = userId;
    }

    public Integer getHospitalId() {
        return this.hospitalId;
    }

    public void setHospitalId(final Integer hospitalId) {
        this.hospitalId = hospitalId;
    }

    public String getUuid() {
        return this.uuid;
    }

    public void setUuid(final String uuid) {
        this.uuid = uuid;
    }

    public static class UserBuilder {
        private String username;
        private String password;
        private List<GrantedAuthority> authorities;
        private boolean accountExpired;
        private boolean accountLocked;
        private boolean credentialsExpired;
        private boolean disabled;
        private Function<String, String> passwordEncoder;
        private Integer userId;
        private String openid;
        private String typeId;
        private String sessionKey;
        private Integer hospitalId;
        private String uuid;

        private UserBuilder() {
            this.passwordEncoder = password -> {
                return password;
            };
        }

        public UserBuilder uuid(String uuid) {
            this.uuid = uuid;
            return this;
        }

        public UserBuilder openid(String openid) {
            this.openid = openid;
            return this;
        }

        public UserBuilder hospitalId(Integer hospitalId) {
            this.hospitalId = hospitalId;
            return this;
        }

        public UserBuilder typeId(String typeId) {
            this.typeId = typeId;
            return this;
        }

        public UserBuilder sessionKey(String sessionKey) {
            this.sessionKey = sessionKey;
            return this;
        }

        public UserBuilder userId(Integer userId) {
            Assert.notNull(userId, "organizationId cannot be null");
            this.userId = userId;
            return this;
        }

        public UserBuilder username(String username) {
            Assert.notNull(username, "username cannot be null");
            this.username = username;
            return this;
        }

        public UserBuilder password(String password) {
            Assert.notNull(password, "password cannot be null");
            this.password = password;
            return this;
        }

        public UserBuilder passwordEncoder(Function<String, String> encoder) {
            Assert.notNull(encoder, "encoder cannot be null");
            this.passwordEncoder = encoder;
            return this;
        }

        public UserBuilder roles(String... roles) {
            List<GrantedAuthority> authorities = new ArrayList<>(roles.length);
            for (String role : roles) {
                Assert.isTrue(!role.startsWith("ROLE_"), () -> {
                    return role + " cannot start with ROLE_ (it is automatically added)";
                });
                authorities.add(new SimpleGrantedAuthority("ROLE_" + role));
            }
            return authorities(authorities);
        }

        public UserBuilder authorities(GrantedAuthority... authorities) {
            return authorities(Arrays.asList(authorities));
        }

        public UserBuilder authorities(Collection<? extends GrantedAuthority> authorities) {
            this.authorities = new ArrayList(authorities);
            return this;
        }

        public UserBuilder authorities(String... authorities) {
            return authorities(AuthorityUtils.createAuthorityList(authorities));
        }

        public UserBuilder accountExpired(boolean accountExpired) {
            this.accountExpired = accountExpired;
            return this;
        }

        public UserBuilder accountLocked(boolean accountLocked) {
            this.accountLocked = accountLocked;
            return this;
        }

        public UserBuilder credentialsExpired(boolean credentialsExpired) {
            this.credentialsExpired = credentialsExpired;
            return this;
        }

        public UserBuilder disabled(boolean disabled) {
            this.disabled = disabled;
            return this;
        }

        public UserDetails build() {
            String encodedPassword = this.passwordEncoder.apply(this.password);
            return new User(this.username, encodedPassword, !this.disabled, !this.accountExpired, !this.credentialsExpired, !this.accountLocked, this.authorities, this.userId, this.sessionKey, this.typeId, this.openid, this.hospitalId, this.uuid);
        }
    }
}
