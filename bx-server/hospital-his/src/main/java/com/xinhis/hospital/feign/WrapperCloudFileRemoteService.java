package com.xinhis.hospital.feign;

import cn.hutool.json.JSONArray;
import cn.hutool.json.JSONUtil;
import com.xinhis.hospital.vo.GlobalStudyVo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 云胶片接口包装服务，统一记录操作日志并将原始 JSON 数组转换为业务 VO。
 */
@Service
public class WrapperCloudFileRemoteService {
    private static final Logger log = LoggerFactory.getLogger(WrapperCloudFileRemoteService.class);

    @Autowired
    private CloudFileRemoteService cloudFileRemoteService;

    /**
     * 云胶片接口返回 JSON 数组字符串，包装层负责转换为业务 VO 列表。
     */
    public List<GlobalStudyVo> getByHisId(String hisId) {
        log.info("请求云胶片接口，查询方式：hisId");
        String result = this.cloudFileRemoteService.getByHisId(hisId);
        log.info("返回云胶片接口，查询方式：hisId，响应长度：{}", result == null ? 0 : result.length());
        JSONArray array = JSONUtil.parseArray(result);
        List<GlobalStudyVo> vo = JSONUtil.toList(array, GlobalStudyVo.class);
        return vo;
    }

    public List<GlobalStudyVo> getByHisName(String name) {
        log.info("请求云胶片接口，查询方式：姓名");
        String result = this.cloudFileRemoteService.getByName(name);
        log.info("返回云胶片接口，查询方式：姓名，响应长度：{}", result == null ? 0 : result.length());
        JSONArray array = JSONUtil.parseArray(result);
        List<GlobalStudyVo> vo = JSONUtil.toList(array, GlobalStudyVo.class);
        return vo;
    }

    public List<GlobalStudyVo> getByIDCard(String idCard) {
        log.info("请求云胶片接口，查询方式：证件号");
        String result = this.cloudFileRemoteService.getByIDCard(idCard);
        log.info("返回云胶片接口，查询方式：证件号，响应长度：{}", result == null ? 0 : result.length());
        JSONArray array = JSONUtil.parseArray(result);
        List<GlobalStudyVo> vo = JSONUtil.toList(array, GlobalStudyVo.class);
        return vo;
    }
}
