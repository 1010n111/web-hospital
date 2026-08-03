package com.hospital.server.feign;

import com.hospital.server.utils.SecurityUtils;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

/**
 * @author huangguochao
 * @date 2022/6/23 5:38 PM
 * @apiNote
 */
class WrapperCloudFileRemoteServiceTest {

    @Test
    void getByIDCard() {
        String s = SecurityUtils.encryptPassword("123456");
        System.out.println(s);
    }
}
