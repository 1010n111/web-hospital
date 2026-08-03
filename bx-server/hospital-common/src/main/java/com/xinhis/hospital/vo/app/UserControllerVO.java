package com.xinhis.hospital.vo.app;

import com.xinhis.hospital.model.User;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;

/**
 * App 用户详情 VO。
 */
public interface UserControllerVO {
    @Data
    @EqualsAndHashCode(callSuper = false)
    @ToString(callSuper = false)
    /**
     * 用户详情响应，包含用户身份信息，注意不要整段日志输出。
     */
    class DetailRes extends User {
    }
}
