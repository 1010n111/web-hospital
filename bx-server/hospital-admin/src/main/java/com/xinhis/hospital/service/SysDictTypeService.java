package com.xinhis.hospital.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.lang.Validator;
import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.mapper.SysDictDataMapper;
import com.xinhis.hospital.mapper.SysDictTypeMapper;
import com.xinhis.hospital.model.SysDictData;
import com.xinhis.hospital.model.SysDictType;
import com.xinhis.hospital.utils.DictUtils;
import com.xinhis.hospital.utils.PageUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.servlet.tags.BindTag;

import javax.annotation.PostConstruct;
import java.util.Arrays;
import java.util.Collection;
import java.util.List;
import java.util.Map;

/**
 * 字典类型服务，负责字典类型维护以及字典数据缓存的初始化和刷新。
 */
@Service
@RequiredArgsConstructor
public class SysDictTypeService extends ServiceImpl<SysDictTypeMapper, SysDictType> {
    private static final Logger log = LoggerFactory.getLogger(SysDictTypeService.class);

    private final SysDictDataMapper dictDataMapper;

    @PostConstruct
    public void init() {
        List<SysDictType> dictTypeList = list();
        for (SysDictType dictType : dictTypeList) {
            QueryWrapper<SysDictData> queryWrapper = new QueryWrapper<>();
            queryWrapper.eq(BindTag.STATUS_VARIABLE_NAME, 0);
            queryWrapper.eq("dict_type", dictType.getDictType());
            queryWrapper.orderByAsc("dict_sort");
            List<SysDictData> dictDatas = this.dictDataMapper.selectList(queryWrapper);
            DictUtils.setDictCache(dictType.getDictType(), dictDatas);
        }
        log.info("初始化字典缓存完成，字典类型数量={}", dictTypeList == null ? 0 : dictTypeList.size());
    }

    /* JADX WARN: Multi-variable type inference failed */
    public TableDataInfo<SysDictType> selectPageDictTypeList(SysDictType dictType) {
        Map<String, Object> params = dictType.getParams();
        LambdaQueryWrapper<SysDictType> lqw = new LambdaQueryWrapper<SysDictType>().like(StrUtil.isNotBlank(dictType.getDictName()), SysDictType::getDictName, dictType.getDictName()).eq(StrUtil.isNotBlank(dictType.getStatus()), SysDictType::getStatus, dictType.getStatus()).like(StrUtil.isNotBlank(dictType.getDictType()), SysDictType::getDictType, dictType.getDictType()).apply(Validator.isNotEmpty(params.get("beginTime")), "date_format(create_time,'%y%m%d') >= date_format({0},'%y%m%d')", params.get("beginTime")).apply(Validator.isNotEmpty(params.get("endTime")), "date_format(create_time,'%y%m%d') <= date_format({0},'%y%m%d')", params.get("endTime"));
        return PageUtils.buildDataInfo((Page) page(PageUtils.buildPage(), lqw));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public List<SysDictType> selectDictTypeList(SysDictType dictType) {
        Map<String, Object> params = dictType.getParams();
        return list(new LambdaQueryWrapper<SysDictType>().like(StrUtil.isNotBlank(dictType.getDictName()), SysDictType::getDictName, dictType.getDictName()).eq(StrUtil.isNotBlank(dictType.getStatus()), SysDictType::getStatus, dictType.getStatus()).like(StrUtil.isNotBlank(dictType.getDictType()), SysDictType::getDictType, dictType.getDictType()).apply(Validator.isNotEmpty(params.get("beginTime")), "date_format(create_time,'%y%m%d') >= date_format({0},'%y%m%d')", params.get("beginTime")).apply(Validator.isNotEmpty(params.get("endTime")), "date_format(create_time,'%y%m%d') <= date_format({0},'%y%m%d')", params.get("endTime")));
    }

    public List<SysDictType> selectDictTypeAll() {
        return list();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public List<SysDictData> selectDictDataByType(String dictType) {
        List<SysDictData> dictDatas = DictUtils.getDictCache(dictType);
        if (CollUtil.isNotEmpty(dictDatas)) {
            return dictDatas;
        }
        List<SysDictData> dictDatas2 = this.dictDataMapper.selectList(new LambdaQueryWrapper<SysDictData>().eq(SysDictData::getStatus, 0).eq(SysDictData::getDictType, dictType).orderByAsc(SysDictData::getDictSort));
        if (CollUtil.isNotEmpty(dictDatas2)) {
            DictUtils.setDictCache(dictType, dictDatas2);
            log.debug("字典缓存未命中后已回填，dictType={}，数量={}", dictType, dictDatas2.size());
            return dictDatas2;
        }
        return null;
    }

    public SysDictType selectDictTypeById(Long dictId) {
        return getById(dictId);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public SysDictType selectDictTypeByType(String dictType) {
        return getOne(new LambdaQueryWrapper<SysDictType>().eq(SysDictType::getDictType, dictType));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public int deleteDictTypeByIds(Long[] dictIds) {
        for (Long dictId : dictIds) {
            SysDictType dictType = selectDictTypeById(dictId);
            if (this.dictDataMapper.selectCount((Wrapper) new LambdaQueryWrapper<SysDictType>().eq(SysDictType::getDictType, dictType.getDictType())).intValue() > 0) {
                throw new CustomException(String.format("%1$s已分配,不能删除", dictType.getDictName()));
            }
        }
        int count = this.baseMapper.deleteBatchIds(Arrays.asList(dictIds));
        if (count > 0) {
            DictUtils.clearDictCache();
            log.info("删除字典类型并清理缓存，数量={}", count);
        }
        return count;
    }

    public void clearCache() {
        DictUtils.clearDictCache();
        log.info("清理字典缓存");
    }

    public int insertDictType(SysDictType dictType) {
        int row = this.baseMapper.insert(dictType);
        if (row > 0) {
            DictUtils.clearDictCache();
            log.info("新增字典类型并清理缓存，dictId={}，dictType={}", dictType.getDictId(), dictType.getDictType());
        }
        return row;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public int updateDictType(SysDictType dictType) {
        SysDictType oldDict = getById(dictType.getDictId());
        this.dictDataMapper.update(null, (Wrapper) new LambdaUpdateWrapper<SysDictType>().set(SysDictType::getDictType, dictType.getDictType()).eq(SysDictType::getDictType, oldDict.getDictType()));
        int row = this.baseMapper.updateById(dictType);
        if (row > 0) {
            DictUtils.clearDictCache();
            log.info("更新字典类型并清理缓存，dictId={}，oldType={}，newType={}", dictType.getDictId(), oldDict.getDictType(), dictType.getDictType());
        }
        return row;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public String checkDictTypeUnique(SysDictType dict) {
        Long dictId = Long.valueOf(Validator.isNull(dict.getDictId()) ? -1L : dict.getDictId().longValue());
        SysDictType dictType = getOne(new LambdaQueryWrapper<SysDictType>().eq(SysDictType::getDictType, dict.getDictType()).last("limit 1"));
        if (Validator.isNotNull(dictType) && dictType.getDictId().longValue() != dictId.longValue()) {
            return "1";
        }
        return "0";
    }
}
