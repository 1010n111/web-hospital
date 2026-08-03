package com.xinhis.hospital.service;

import cn.hutool.core.date.DateUnit;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.lang.Assert;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.mapper.ScheduleDetailMapper;
import com.xinhis.hospital.model.ScheduleDetail;
import com.xinhis.hospital.model.ScheduleInfo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * 排班明细服务，负责按时间间隔拆分号源、加号和查询可用号源明细。
 */
@Service
public class ScheduleDetailService extends ServiceImpl<ScheduleDetailMapper, ScheduleDetail> {
    private static final Logger log = LoggerFactory.getLogger(ScheduleDetailService.class);

    /**
     * 根据排班开始/结束时间和间隔生成号源明细，并将总号源尽量均分到各时间段。
     */
    @Transactional(rollbackFor = Exception.class)
    public int generateScheduleDetail(ScheduleInfo scheduleInfo) {
        Integer totalNum = scheduleInfo.getTotalNum();
        Integer intervalmin = scheduleInfo.getIntervalMin();
        int maxmin = (int) DateUtil.between(scheduleInfo.getBeginTime(), scheduleInfo.getEndTime(), DateUnit.MINUTE);
        int reuslt = (maxmin / intervalmin.intValue()) + (maxmin % intervalmin.intValue() > 0 ? 1 : 0);
        if (reuslt == 0) {
            throw new CustomException("工作时长小于时间间隔");
        }
        int mod = totalNum.intValue() % reuslt;
        int num = totalNum.intValue() / reuslt;
        int mkEveryTotal = 0;
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < reuslt; i++) {
            int itemNum = mod > 0 ? num + 1 : num;
            if (mod > 0) {
                mod--;
            }
            mkEveryTotal += itemNum;
            if (mkEveryTotal > totalNum.intValue()) {
                itemNum = 0;
            }
            ScheduleDetail t = new ScheduleDetail();
            t.setScheduleId(scheduleInfo.getId());
            t.setVisitType(scheduleInfo.getVisitType());
            t.setBeginTime(DateUtil.offsetMinute(scheduleInfo.getBeginTime(), intervalmin.intValue() * i));
            t.setEndTime(DateUtil.offsetMinute(t.getBeginTime(), intervalmin.intValue()));
            t.setTotalNum(Integer.valueOf(itemNum));
            t.setRemainNum(t.getTotalNum());
            t.setLockNum(0);
            t.setStatus(0);
            arrayList.add(t);
        }
        saveBatch(arrayList);
        log.debug("生成排班明细，scheduleId={}，detailCount={}，totalNum={}", scheduleInfo.getId(), reuslt, totalNum);
        return reuslt;
    }

    /**
     * 对指定排班明细加号，同时由上层负责同步排班总号源。
     */
    public int addNum(Integer id, Integer num) {
        ScheduleDetail detail = getById(id);
        Assert.notNull(detail, "排班计划不存在.");
        int rows = this.baseMapper.addNum(id, num);
        log.info("排班明细加号，detailId={}，addNum={}，rows={}", id, num, rows);
        return rows;
    }

    public List<Map<String, Object>> getScheduleDetails(Integer scheduleId) {
        return this.baseMapper.getScheduleDetails(scheduleId);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public List<ScheduleDetail> getScheduleDetailCommon(Integer scheduleId) {
        QueryWrapper<ScheduleDetail> queryWrapper = new QueryWrapper<>();
        queryWrapper.lambda().eq(ScheduleDetail::getScheduleId, scheduleId).orderByAsc(ScheduleDetail::getId);
        return list(queryWrapper);
    }

    public boolean delByInfoId(Integer scheduleInfoId) {
        QueryWrapper<ScheduleDetail> queryWrapper = new QueryWrapper<>();
        queryWrapper.lambda().eq(ScheduleDetail::getScheduleId, scheduleInfoId);
        boolean removed = remove(queryWrapper);
        log.debug("删除排班明细，scheduleId={}，removed={}", scheduleInfoId, removed);
        return removed;
    }
}
