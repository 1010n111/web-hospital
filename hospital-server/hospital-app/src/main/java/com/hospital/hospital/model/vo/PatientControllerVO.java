package com.hospital.server.model.vo;

import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;

/**
 * 患者相关接口入参视图集合。
 */
public interface PatientControllerVO {
    /**
     * 新增患者/就诊人信息。
     */
    @Data
    class Create {
        /** 患者姓名。 */
        private String name;
        /** 证件号码。 */
        private String cardNo;
        /** 证件类型。 */
        private Integer cardType;
        /** 手机号码。 */
        private String mobile;
        /** 婚姻状态。 */
        private Integer maritalStatus;
        /** 性别。 */
        private Integer sex;
        /** 短信验证码。 */
        private String smsCode;
        /** 邮箱地址。 */
        private String email;
        /** 联系地址。 */
        private String address;
        /** 是否默认联系人。 */
        private Integer isDefault;
        /** 与患者关系。 */
        private Integer relationship;

    }

    /**
     * 编辑患者/就诊人信息。
     */
    @Data
    @EqualsAndHashCode(callSuper = false)
    @ToString(callSuper = false)
    class Update extends Create {
        /** 主键ID。 */
        private Integer id;

    }
}
