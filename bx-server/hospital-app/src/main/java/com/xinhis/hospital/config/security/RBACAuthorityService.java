package com.xinhis.hospital.config.security;

import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Service;

import javax.servlet.http.HttpServletRequest;

@Service("RBACAuthorityService")
public class RBACAuthorityService {
    /**
     * 当前版本暂未启用细粒度 RBAC，统一放行；后续接入权限规则时在此收敛判断逻辑。
     */
    public boolean hasPermission(HttpServletRequest request, Authentication authentication) {
        return true;
    }
}
