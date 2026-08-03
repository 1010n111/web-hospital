package com.xinhis.hospital.feign;

import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

/**
 * 云胶片远程接口客户端，返回值为云胶片服务原始 JSON 字符串。
 */
@FeignClient(name = "CloudFileRemoteService", url = "http://123.7.77.129:9006/api/Values")
public interface CloudFileRemoteService {
    /** 根据 HIS 患者标识查询云胶片检查记录。 */
    @GetMapping({"/GetByHisId"})
    String getByHisId(@RequestParam("hisid") String hisId);

    /** 根据患者姓名查询云胶片检查记录，调用方日志不得输出完整姓名。 */
    @GetMapping({"/GetByName"})
    String getByName(@RequestParam("nm") String name);

    /** 根据证件号查询云胶片检查记录，调用方日志不得输出完整证件号。 */
    @GetMapping({"/GetByIDCARDNO"})
    String getByIDCard(@RequestParam("cardno") String cardno);
}
