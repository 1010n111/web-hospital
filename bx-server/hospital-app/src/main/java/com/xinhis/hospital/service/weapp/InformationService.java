package com.xinhis.hospital.service.weapp;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.core.PaginationResult;
import com.xinhis.hospital.mapper.InformationMapper;
import com.xinhis.hospital.model.Information;
import org.springframework.stereotype.Service;

@Service
public class InformationService extends ServiceImpl<InformationMapper, Information> {
    /* JADX WARN: Multi-variable type inference failed */
    public PaginationResult<Information> list(Integer pageIndex, Integer type) {
        LambdaQueryWrapper<Information> query = ((new LambdaQueryWrapper<Information>().eq(Information::getStatus, 0)).eq(Information::getType, type)).orderByDesc(Information::getId);
        Page<Information> page = (Page) this.baseMapper.selectPage(new Page(pageIndex.intValue(), 10), query);
        return PaginationResult.newInstance(Long.valueOf(page.getTotal()), page.getRecords(), pageIndex, 10);
    }
}
