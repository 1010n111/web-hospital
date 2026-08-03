package com.xinhis.hospital.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.convert.Convert;
import cn.hutool.core.lang.Validator;
import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.constant.Constants;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.mapper.SysConfigMapper;
import com.xinhis.hospital.model.SysConfig;
import com.xinhis.hospital.utils.PageUtils;
import com.xinhis.hospital.utils.RedisCache;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import javax.annotation.PostConstruct;
import java.util.Arrays;
import java.util.Collection;
import java.util.List;
import java.util.Map;

/**
 * 系统参数服务，负责参数查询、维护以及 Redis 参数缓存同步。
 */
@Service
@RequiredArgsConstructor
public class SysConfigService extends ServiceImpl<SysConfigMapper, SysConfig> {
    private static final Logger log = LoggerFactory.getLogger(SysConfigService.class);

    private final RedisCache redisCache;

    @PostConstruct
    public void init() {
        List<SysConfig> configsList = this.baseMapper.selectList(new LambdaQueryWrapper<SysConfig>());
        for (SysConfig config : configsList) {
            this.redisCache.setCacheObject(getCacheKey(config.getConfigKey()), config.getConfigValue());
        }
        log.info("初始化系统参数缓存完成，数量={}", configsList == null ? 0 : configsList.size());
    }

    /* JADX WARN: Multi-variable type inference failed */
    public TableDataInfo<SysConfig> selectPageConfigList(SysConfig config) {
        Map<String, Object> params = config.getParams();
        LambdaQueryWrapper<SysConfig> lqw = new LambdaQueryWrapper<SysConfig>().like(StrUtil.isNotBlank(config.getConfigName()), SysConfig::getConfigName, config.getConfigName()).eq(StrUtil.isNotBlank(config.getConfigType()), SysConfig::getConfigType, config.getConfigType()).like(StrUtil.isNotBlank(config.getConfigKey()), SysConfig::getConfigKey, config.getConfigKey()).apply(Validator.isNotEmpty(params.get("beginTime")), "date_format(create_time,'%y%m%d') >= date_format({0},'%y%m%d')", params.get("beginTime")).apply(Validator.isNotEmpty(params.get("endTime")), "date_format(create_time,'%y%m%d') <= date_format({0},'%y%m%d')", params.get("endTime"));
        return PageUtils.buildDataInfo((Page) page(PageUtils.buildPage(), lqw));
    }

    public SysConfig selectConfigById(Long configId) {
        return this.baseMapper.selectById(configId);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public String selectConfigByKey(String configKey) {
        String configValue = Convert.toStr(this.redisCache.getCacheObject(getCacheKey(configKey)));
        if (Validator.isNotEmpty(configValue)) {
            return configValue;
        }
        SysConfig retConfig = this.baseMapper.selectOne(new LambdaQueryWrapper<SysConfig>().eq(SysConfig::getConfigKey, configKey));
        if (Validator.isNotNull(retConfig)) {
            this.redisCache.setCacheObject(getCacheKey(configKey), retConfig.getConfigValue());
            return retConfig.getConfigValue();
        }
        return "";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public List<SysConfig> selectConfigList(SysConfig config) {
        Map<String, Object> params = config.getParams();
        LambdaQueryWrapper<SysConfig> lqw = new LambdaQueryWrapper<SysConfig>().like(StrUtil.isNotBlank(config.getConfigName()), SysConfig::getConfigName, config.getConfigName()).eq(StrUtil.isNotBlank(config.getConfigType()), SysConfig::getConfigType, config.getConfigType()).like(StrUtil.isNotBlank(config.getConfigKey()), SysConfig::getConfigKey, config.getConfigKey()).apply(Validator.isNotEmpty(params.get("beginTime")), "date_format(create_time,'%y%m%d') >= date_format({0},'%y%m%d')", params.get("beginTime")).apply(Validator.isNotEmpty(params.get("endTime")), "date_format(create_time,'%y%m%d') <= date_format({0},'%y%m%d')", params.get("endTime"));
        return this.baseMapper.selectList(lqw);
    }

    public int insertConfig(SysConfig config) {
        int row = this.baseMapper.insert(config);
        if (row > 0) {
            this.redisCache.setCacheObject(getCacheKey(config.getConfigKey()), config.getConfigValue());
            log.info("新增系统参数并刷新缓存，configKey={}", config.getConfigKey());
        }
        return row;
    }

    public int updateConfig(SysConfig config) {
        int row = this.baseMapper.updateById(config);
        if (row > 0) {
            this.redisCache.setCacheObject(getCacheKey(config.getConfigKey()), config.getConfigValue());
            log.info("更新系统参数并刷新缓存，configId={}，configKey={}", config.getConfigId(), config.getConfigKey());
        }
        return row;
    }

    public int deleteConfigByIds(Long[] configIds) {
        for (Long configId : configIds) {
            SysConfig config = selectConfigById(configId);
            if (StrUtil.equals("Y", config.getConfigType())) {
                throw new CustomException(String.format("内置参数【%1$s】不能删除 ", config.getConfigKey()));
            }
        }
        int count = this.baseMapper.deleteBatchIds(Arrays.asList(configIds));
        if (count > 0) {
            Collection<String> keys = this.redisCache.keys("sys_config:*");
            this.redisCache.deleteObject(keys);
            log.info("批量删除系统参数并清理缓存，数量={}", count);
        }
        return count;
    }

    public void clearCache() {
        Collection<String> keys = this.redisCache.keys("sys_config:*");
        this.redisCache.deleteObject(keys);
        log.info("清理系统参数缓存，keyCount={}", keys == null ? 0 : keys.size());
    }

    /* JADX WARN: Multi-variable type inference failed */
    public String checkConfigKeyUnique(SysConfig config) {
        Long configId = Long.valueOf(Validator.isNull(config.getConfigId()) ? -1L : config.getConfigId().longValue());
        SysConfig info = this.baseMapper.selectOne(new LambdaQueryWrapper<SysConfig>().eq(SysConfig::getConfigKey, config.getConfigKey()));
        if (Validator.isNotNull(info) && info.getConfigId().longValue() != configId.longValue()) {
            return "1";
        }
        return "0";
    }

    private String getCacheKey(String configKey) {
        return Constants.SYS_CONFIG_KEY + configKey;
    }
}
