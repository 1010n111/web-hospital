package com.hospital.server.service;

import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.domain.TableDataInfo;
import com.hospital.server.mapper.SysDictDataMapper;
import com.hospital.server.model.SysDictData;
import com.hospital.server.utils.DictUtils;
import com.hospital.server.utils.PageUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.List;

/**
 * 字典数据服务。
 *
 * <p>提供字典数据的分页查询、列表查询和增删改维护能力。</p>
 */
@Service
public class SysDictDataService extends ServiceImpl<SysDictDataMapper, SysDictData> {
    private static final Logger log = LoggerFactory.getLogger(SysDictDataService.class);

    /**
     * 分页查询字典数据。
     *
     * @param dictData 查询条件
     * @return 分页数据
     */
    /* JADX WARN: Multi-variable type inference failed */
    public TableDataInfo<SysDictData> selectPageDictDataList(SysDictData dictData) {
        LambdaQueryWrapper<SysDictData> lqw = new LambdaQueryWrapper<SysDictData>().eq(StrUtil.isNotBlank(dictData.getDictType()), SysDictData::getDictType, dictData.getDictType()).like(StrUtil.isNotBlank(dictData.getDictLabel()), SysDictData::getDictLabel, dictData.getDictLabel()).eq(StrUtil.isNotBlank(dictData.getStatus()), SysDictData::getStatus, dictData.getStatus()).orderByAsc(SysDictData::getDictSort);
        return PageUtils.buildDataInfo((Page) page(PageUtils.buildPage(), lqw));
    }

    /**
     * 查询字典数据列表。
     *
     * @param dictData 查询条件
     * @return 字典数据列表
     */
    /* JADX WARN: Multi-variable type inference failed */
    public List<SysDictData> selectDictDataList(SysDictData dictData) {
        return list(new LambdaQueryWrapper<SysDictData>().eq(StrUtil.isNotBlank(dictData.getDictType()), SysDictData::getDictType, dictData.getDictType()).like(StrUtil.isNotBlank(dictData.getDictLabel()), SysDictData::getDictLabel, dictData.getDictLabel()).eq(StrUtil.isNotBlank(dictData.getStatus()), SysDictData::getStatus, dictData.getStatus()).orderByAsc(SysDictData::getDictSort));
    }

    /**
     * 根据字典类型和值查询字典标签。
     *
     * @param dictType 字典类型
     * @param dictValue 字典值
     * @return 字典标签
     */
    /* JADX WARN: Multi-variable type inference failed */
    public String selectDictLabel(String dictType, String dictValue) {
        return getOne(new LambdaQueryWrapper<SysDictData>().eq(SysDictData::getDictType, dictType).eq(SysDictData::getDictValue, dictValue)).getDictLabel();
    }

    /**
     * 根据主键查询字典数据。
     *
     * @param dictCode 字典主键
     * @return 字典数据
     */
    public SysDictData selectDictDataById(Long dictCode) {
        return getById(dictCode);
    }

    /**
     * 根据主键批量删除字典数据。
     *
     * @param dictCodes 字典主键数组
     * @return 删除条数
     */
    public int deleteDictDataByIds(Long[] dictCodes) {
        int row = this.baseMapper.deleteBatchIds(Arrays.asList(dictCodes));
        if (row > 0) {
            DictUtils.clearDictCache();
            log.info("删除字典数据成功，删除条数={}，已清理字典缓存", row);
        }
        return row;
    }

    /**
     * 新增字典数据。
     *
     * @param dictData 字典数据
     * @return 影响条数
     */
    public int insertDictData(SysDictData dictData) {
        int row = this.baseMapper.insert(dictData);
        if (row > 0) {
            DictUtils.clearDictCache();
            log.info("新增字典数据成功，dictCode={}，已清理字典缓存", dictData.getDictCode());
        }
        return row;
    }

    /**
     * 更新字典数据。
     *
     * @param dictData 字典数据
     * @return 影响条数
     */
    public int updateDictData(SysDictData dictData) {
        int row = this.baseMapper.updateById(dictData);
        if (row > 0) {
            DictUtils.clearDictCache();
            log.info("更新字典数据成功，dictCode={}，已清理字典缓存", dictData.getDictCode());
        }
        return row;
    }
}
