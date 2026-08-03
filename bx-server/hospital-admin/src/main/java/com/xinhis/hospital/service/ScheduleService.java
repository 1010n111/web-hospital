package com.xinhis.hospital.service;

import lombok.RequiredArgsConstructor;
import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.lang.Assert;
import com.baomidou.mybatisplus.core.conditions.Wrapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.xinhis.hospital.domain.TableDataInfo;
import com.xinhis.hospital.dto.BatchScheduleConfigDTO;
import com.xinhis.hospital.dto.BatchScheduleDTO;
import com.xinhis.hospital.dto.DoctorPlanDTO;
import com.xinhis.hospital.exception.CustomException;
import com.xinhis.hospital.feign.WrapperHisRemoteService;
import com.xinhis.hospital.mapper.ScheduleInfoMapper;
import com.xinhis.hospital.mapper.ScheduleReplaceMapper;
import com.xinhis.hospital.mapper.ScheduleStopMapper;
import com.xinhis.hospital.model.*;
import com.xinhis.hospital.utils.DateUtils;
import com.xinhis.hospital.utils.PageUtils;
import com.xinhis.hospital.utils.RedisCache;
import com.xinhis.hospital.vo.*;
import org.apache.commons.lang3.StringUtils;
import org.bouncycastle.jcajce.util.AnnotatedPrivateKey;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.BeanUtils;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.servlet.tags.BindTag;

import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

/**
 * 后台排班服务，负责手工排班、停诊替诊、复制排班以及 HIS 排班同步。
 */
@Service
@RequiredArgsConstructor
public class ScheduleService extends ServiceImpl<ScheduleInfoMapper, ScheduleInfo> {
    public static final String syncHisDoctorPlanKey = "syncHisDoctorPlan";
    private static final Logger log = LoggerFactory.getLogger(ScheduleService.class);
    private final DepartmentService departmentService;
    private final DoctorService doctorService;
    private final ScheduleDetailService scheduleDetailService;
    private final ScheduleStopMapper stopMapper;
    private final ScheduleReplaceMapper replaceMapper;
    private final RegisterTypeService registerTypeService;
    private final WrapperHisRemoteService wrapperHisRemoteService;
    private final DepartmentDoctorService departmentDoctorService;
    private final RedisCache redisCache;

    /**
     * 将 HIS 返回的 HH:mm 时间划分为上午、下午、晚上三个就诊时段。
     */
    public static int getTimePeriod(String timeStr) {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("HH:mm");
        try {
            LocalTime time = LocalTime.parse(timeStr, formatter);
            int hour = time.getHour();
            if (hour >= 0 && hour < 12) {
                return 1;
            }
            if (hour >= 12 && hour < 18) {
                return 2;
            }
            return 3;
        } catch (DateTimeParseException e) {
            throw new IllegalArgumentException("时间格式错误，请使用 HH:mm 格式（如 08:23）");
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private List<ScheduleInfo> getScheduleInfoList(Integer depId, List<Integer> doctorIds, List<String> visitDates) {
        QueryWrapper<ScheduleInfo> queryWrapper = new QueryWrapper<>();
        queryWrapper.lambda().eq(depId != null, ScheduleInfo::getDeptId, depId).in(ScheduleInfo::getDoctorId, doctorIds).in(ScheduleInfo::getVisitDate, visitDates);
        return list(queryWrapper);
    }

    private ScheduleInfo makeInfo(Integer deptId, Doctor doctor, BatchScheduleConfigDTO vt, String visitDate, List<RegisterType> registerTypeList) {
        ScheduleInfo t = new ScheduleInfo();
        t.setDeptId(deptId);
        t.setDoctorId(doctor.getId());
        t.setBeginTime(vt.getBeginTime());
        t.setEndTime(vt.getEndTime());
        t.setVisitDate(DateUtil.parseDate(visitDate));
        t.setVisitType(vt.getVisitType());
        t.setDoctorName(doctor.getDoctorName());
        t.setDeptName(doctor.getDeptName());
        List<RegisterType> rtList = registerTypeList.stream().filter(r -> {
            return r.getHisRegTypeId().equals(vt.getRegTypeId());
        }).collect(Collectors.toList());
        RegisterType registerType = rtList.get(0);
        t.setRegTypeName(registerType != null ? registerType.getName() : "");
        t.setRegTypeId(registerType.getHisRegTypeId());
        t.setRegType(registerType.getRegType());
        t.setCheckFee(registerType.getCheckFee());
        t.setRegFee(registerType.getRegisterFee());
        t.setRemainNum(vt.getTotalNum());
        t.setTotalNum(vt.getTotalNum());
        t.setSpecial(vt.getSpecial());
        t.setSource(1);
        t.setIntervalMin(vt.getIntervalMin());
        t.setStatus(0);
        return t;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional(rollbackFor = {Exception.class})
    public synchronized int batchSaveSchedule(BatchScheduleDTO batchScheduleDTO) {
        log.info("开始批量新增排班，doctorCount={}，dateCount={}，configCount={}", batchScheduleDTO.getDoctorIds() == null ? 0 : batchScheduleDTO.getDoctorIds().size(), batchScheduleDTO.getVisitDate() == null ? 0 : batchScheduleDTO.getVisitDate().size(), batchScheduleDTO.getScheduleInfoConfig() == null ? 0 : batchScheduleDTO.getScheduleInfoConfig().size());
        List<Integer> doctorIds = batchScheduleDTO.getDoctorIds();
        if (doctorIds == null || doctorIds.size() == 0) {
            throw new CustomException("排班医生参数错误！");
        }
        Integer deptId = batchScheduleDTO.getDeptId();
        List<String> visitDateList = batchScheduleDTO.getVisitDate();
        List<BatchScheduleConfigDTO> scheduleInfoConfig = batchScheduleDTO.getScheduleInfoConfig();
        Page<Doctor> page = new Page<>(1L, doctorIds.size());
        Page<Doctor> pd = this.doctorService.findListPage(page, deptId, doctorIds);
        if (pd.getTotal() == 0) {
            throw new CustomException("排班医生不存在！！");
        }
        List<Integer> visitTypeList = scheduleInfoConfig.stream().map(BatchScheduleConfigDTO::getVisitType).collect(Collectors.toList());
        if (visitTypeList == null || visitTypeList.size() == 0) {
            throw new CustomException("请选择排班时间！！");
        }
        List<String> regTypeIds = scheduleInfoConfig.stream().map(BatchScheduleConfigDTO::getRegTypeId).collect(Collectors.toList());
        List<Doctor> doctorList = pd.getRecords();
        List<Integer> realDoctorIds = doctorList.stream().map(d -> {
            return d.getId();
        }).collect(Collectors.toList());
        List<ScheduleInfo> existScheduleInfoList = getScheduleInfoList(null, realDoctorIds, visitDateList);
        List<RegisterType> registerTypeList = this.registerTypeService.list(new LambdaQueryWrapper<RegisterType>().in(RegisterType::getHisRegTypeId, regTypeIds));
        int saveCount = 0;
        for (Doctor doctor : doctorList) {
            for (String visitDate : visitDateList) {
                for (BatchScheduleConfigDTO vt : scheduleInfoConfig) {
                    List<ScheduleInfo> existDSList = existScheduleInfoList.stream().filter(scheduleInfo -> {
                        String vd = DateUtil.format(scheduleInfo.getVisitDate(), "yyyy-MM-dd");
                        return doctor.getId().equals(scheduleInfo.getDoctorId()) && visitDate.equals(vd) && vt.getVisitType().equals(scheduleInfo.getVisitType());
                    }).collect(Collectors.toList());
                    if (existDSList == null || existDSList.size() <= 0) {
                        ScheduleInfo info = makeInfo(deptId, doctor, vt, visitDate, registerTypeList);
                        save(info);
                        this.scheduleDetailService.generateScheduleDetail(info);
                        saveCount++;
                    }
                }
            }
        }
        log.info("结束批量新增排班，新增数量={}", saveCount);
        return saveCount;
    }

    @Transactional(rollbackFor = {Exception.class})
    public synchronized int saveSchedule(ScheduleInfo t) {
        ScheduleInfo info = getScheduleInfo(t.getDoctorId(), t.getVisitType(), t.getVisitDate());
        if (info != null) {
            throw new CustomException("排班已经存在,不要重复排班!  排班科室" + info.getDeptName());
        }
        Doctor doctor = this.doctorService.getById(t.getDoctorId());
        if (doctor == null) {
            throw new CustomException("医生不存在");
        }
        Department department = this.departmentService.getById(t.getDeptId());
        if (department == null) {
            throw new CustomException("科室不存在");
        }
        t.setDeptId(department.getId());
        t.setDeptName(department.getDeptName());
        t.setDoctorName(doctor.getDoctorName());
        t.setRemainNum(t.getTotalNum());
        t.setStatus(0);
        int cnt = 0;
        if (save(t)) {
            cnt = this.scheduleDetailService.generateScheduleDetail(t);
        }
        log.info("新增单个排班，scheduleId={}，doctorId={}，deptId={}，detailCount={}", t.getId(), t.getDoctorId(), t.getDeptId(), cnt);
        return cnt;
    }

    public TableDataInfo getScheduleInfoList(ScheduleVo scheduleVo) {
        List<Doctor> doctors;
        String hisDeptId = scheduleVo.getHisDeptId();
        if (StringUtils.isBlank(hisDeptId) && scheduleVo.getDeptId() != null) {
            Department department = this.departmentService.getById(scheduleVo.getDeptId());
            if (department != null) {
                hisDeptId = department.getHisDeptId();
                scheduleVo.setHisDeptId(hisDeptId);
            }
        }
        if (StringUtils.isBlank(hisDeptId) || (doctors = this.doctorService.getDoctorListByHisDeptId(hisDeptId)) == null || doctors.isEmpty()) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        long total = 0L;
        for (Doctor doctor : doctors) {
            if (!StringUtils.isNotBlank(scheduleVo.getDoctorName()) || doctor.getDoctorName().equals(scheduleVo.getDoctorName())) {
                arrayList.add(get7dayScheduleInfo(doctor, scheduleVo, 1));
                arrayList.add(get7dayScheduleInfo(doctor, scheduleVo, 2));
                arrayList.add(get7dayScheduleInfo(doctor, scheduleVo, 3));
                total++;
            }
        }
        TableDataInfo rspData = new TableDataInfo();
        rspData.setCode(200);
        rspData.setMsg("查询成功");
        rspData.setRows(arrayList);
        rspData.setTotal(total);
        return rspData;
    }

    private Map<String, Object> get7dayScheduleInfo(Doctor doctor, ScheduleVo scheduleVo, Integer visitType) {
        Date visitDate = new Date();
        if (StringUtils.isNotBlank(scheduleVo.getBeginDate())) {
            visitDate = DateUtil.parse(scheduleVo.getBeginDate(), DatePattern.PURE_DATE_PATTERN);
        }
        Map<String, Object> map = new HashMap<>();
        map.put("doctorId", doctor.getId());
        map.put("deptId", scheduleVo.getDeptId());
        map.put("deptName", null);
        map.put("hisDeptId", scheduleVo.getHisDeptId());
        map.put("doctorName", doctor.getDoctorName());
        map.put("visitType", visitType);
        map.put("deptName", doctor.getDeptName());
        if (visitType.intValue() == 1) {
            map.put("visitTypeName", "上午");
        }
        if (visitType.intValue() == 2) {
            map.put("visitTypeName", "下午");
        }
        if (visitType.intValue() == 3) {
            map.put("visitTypeName", "晚上");
        }
        for (int i = 0; i < 7; i++) {
            Date day = DateUtil.offsetDay(visitDate, i);
            ScheduleInfo info = getScheduleInfo(doctor.getId(), visitType, day, null);
            if (info != null) {
                map.put("scheduleId" + i, info.getId());
                map.put("scheduleDeptId" + i, info.getDeptId());
                map.put("scheduleDeptName" + i, info.getDeptName());
                map.put("quantity" + i, info.getTotalNum());
                map.put("remain" + i, info.getRemainNum());
                map.put(BindTag.STATUS_VARIABLE_NAME + i, info.getStatus());
            }
        }
        return map;
    }

    private ScheduleInfo getScheduleInfo(Integer doctorId, Integer visitType, Date visitDate) {
        return getScheduleInfo(doctorId, visitType, visitDate, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private ScheduleInfo getScheduleInfo(Integer doctorId, Integer visitType, Date visitDate, Integer deptId) {
        ScheduleInfo info = getOne(new LambdaQueryWrapper<ScheduleInfo>().eq(ScheduleInfo::getDoctorId, doctorId).eq(deptId != null, ScheduleInfo::getDeptId, deptId).eq(ScheduleInfo::getVisitType, visitType).eq(ScheduleInfo::getVisitDate, DateUtil.formatDate(visitDate)));
        return info;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public List<ScheduleInfo> getTodayDoctorScheduleInfo(Integer doctorId) {
        QueryWrapper<ScheduleInfo> queryWrapper = new QueryWrapper<>();
        queryWrapper.lambda().eq(ScheduleInfo::getDoctorId, doctorId).eq(ScheduleInfo::getVisitDate, DateUtil.today()).eq(ScheduleInfo::getStatus, 0).orderByAsc(ScheduleInfo::getId);
        List<ScheduleInfo> info = list(queryWrapper);
        return info;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional(rollbackFor = {Exception.class})
    public boolean revokeSchedule(Integer scheduleId) {
        ScheduleInfo info = getById(scheduleId);
        if (info == null) {
            throw new CustomException("排班计划不存在");
        }
        if (!info.getTotalNum().equals(info.getRemainNum())) {
            throw new CustomException("已经有人挂号,不支持撤销");
        }
        if (removeById(scheduleId)) {
            log.info("撤销排班，scheduleId={}", scheduleId);
            return this.scheduleDetailService.remove(new LambdaQueryWrapper<ScheduleDetail>().eq(ScheduleDetail::getScheduleId, scheduleId));
        }
        return false;
    }

    @Transactional(rollbackFor = {Exception.class})
    public int batchAddNum(List<BatchAddNumVo> list) {
        int cnt = 0;
        Integer scheduleId = null;
        int totalNum = 0;
        for (BatchAddNumVo vo : list) {
            ScheduleDetail detail = this.scheduleDetailService.getById(vo.getId());
            if (detail == null) {
                throw new CustomException("排班计划不存在");
            }
            cnt += this.scheduleDetailService.addNum(vo.getId(), vo.getAddNum());
            scheduleId = detail.getScheduleId();
            totalNum += vo.getAddNum().intValue();
        }
        this.baseMapper.addNumSchedule(scheduleId, Integer.valueOf(totalNum));
        return cnt;
    }

    public List<Map<String, Object>> getNotScheduleDates(Integer id) {
        ScheduleInfo info = getById(id);
        if (info == null) {
            return null;
        }
        List<Map<String, Object>> list = new ArrayList<>();
        for (int i = 0; i < 30; i++) {
            Date day = DateUtil.offsetDay(new Date(), i);
            ScheduleInfo t = getScheduleInfo(info.getDoctorId(), info.getVisitType(), day);
            if (t == null) {
                Map<String, Object> map = new HashMap<>();
                map.put(AnnotatedPrivateKey.LABEL, DateUtil.dayOfWeekEnum(day).toChinese() + " " + DateUtil.format(day, "MM/dd"));
                map.put("value", DateUtil.formatDate(day));
                list.add(map);
            }
        }
        return list;
    }

    @Transactional(rollbackFor = {Exception.class})
    public int copy(CopyVo copyVo) {
        int cnt;
        if (copyVo.getCopyType() == 1) {
            cnt = copyWithMonth(copyVo);
        } else {
            cnt = copyWithDay(copyVo);
        }
        return cnt;
    }

    @Transactional(rollbackFor = Exception.class)
    public int copyWithMonth(CopyVo copyVo) {
        int cnt = 0;
        ScheduleInfo info = getById(copyVo.getId());
        Assert.notNull(info, "排班不存在");
        Assert.notBlank(copyVo.getCopyDates(), "复制排班月份不能为空");
        String[] copyMonthList = copyVo.getCopyDates().split(",");
        for (String month : copyMonthList) {
            Integer m = Integer.valueOf(month);
            if (DateUtil.thisMonth() <= m - 1) {
                cnt += copyMonth(copyVo.getId(), m - 1);
            }
        }
        return cnt;
    }

    @Transactional(rollbackFor = Exception.class)
    public int copyMonth(Integer id, Integer month) {
        int cnt = 0;
        Calendar calendar = Calendar.getInstance();
        calendar.set(Calendar.MONTH, month);
        Date firstMDay = DateUtil.beginOfMonth(calendar.getTime());
        int i = 0;
        while (true) {
            int i2 = i;
            i++;
            Date copyDate = DateUtil.offsetDay(firstMDay, i2);
            if (DateUtil.month(firstMDay) == DateUtil.month(copyDate)) {
                Date today = new Date();
                if (DateUtil.thisMonth() != DateUtil.month(copyDate) || copyDate.compareTo(today) > 0) {
                    cnt += saveCopyScheduleInfo(id, copyDate);
                }
            } else {
                return cnt;
            }
        }
    }

    @Transactional(rollbackFor = Exception.class)
    public int saveCopyScheduleInfo(Integer id, Date copyDate) {
        int cnt = 0;
        ScheduleInfo info = getById(id);
        if (getScheduleInfo(info.getDoctorId(), info.getVisitType(), copyDate) == null) {
            info.setId(null);
            info.setSource(2);
            info.setVisitDate(copyDate);
            info.setCreateBy(null);
            info.setCreateTime(null);
            info.setUpdateBy(null);
            info.setUpdateTime(null);
            cnt = saveSchedule(info);
        }
        return cnt;
    }

    @Transactional(rollbackFor = Exception.class)
    public int copyWithDay(CopyVo copyVo) {
        ScheduleInfo info = getById(copyVo.getId());
        Assert.notNull(info, "排班不存在");
        Assert.notBlank(copyVo.getCopyDates(), "复制排班日期不能为空");
        String[] copyDateList = copyVo.getCopyDates().split(",");
        int cnt = 0;
        for (String copyDate : copyDateList) {
            cnt += saveCopyScheduleInfo(info.getId(), DateUtil.parseDate(copyDate));
        }
        return cnt;
    }

    @Transactional(rollbackFor = {Exception.class})
    public int stop(Integer id, String stopReason) {
        ScheduleInfo info = getById(id);
        Assert.notNull(info, "排班不存在");
        Assert.notBlank(stopReason, "停诊原因不能为空");
        if (!info.getTotalNum().equals(info.getRemainNum())) {
            throw new CustomException("已有挂号,不允许停诊");
        }
        if (info.getStatus().intValue() != 0) {
            throw new CustomException("当前状态,不允许停诊");
        }
        info.setStatus(1);
        if (updateById(info)) {
            log.info("停诊排班，scheduleId={}，doctorId={}，deptId={}", id, info.getDoctorId(), info.getDeptId());
            return this.stopMapper.insert(new ScheduleStop(id, stopReason));
        }
        return 0;
    }

    @Transactional(rollbackFor = {Exception.class})
    public int replace(Integer id, Integer doctorId, String stopReason) {
        ScheduleInfo info = getById(id);
        Doctor doctor = this.doctorService.getById(doctorId);
        Assert.notNull(info, "排班不存在");
        Assert.notNull(doctor, "替诊医生不存在");
        Assert.notBlank(stopReason, "停诊原因不能为空");
        if (info.getStatus().intValue() != 0) {
            throw new CustomException("当前状态，不能进行替诊！");
        }
        if (getScheduleInfo(doctorId, info.getVisitType(), info.getVisitDate()) != null) {
            throw new CustomException("当前医生已有排班，不能进行替诊！");
        }
        info.setStatus(2);
        if (updateById(info)) {
            String doctorName = doctor.getDoctorName();
            log.info("替诊排班，scheduleId={}，oldDoctorId={}，newDoctorId={}", id, info.getDoctorId(), doctorId);
            return this.replaceMapper.insert(new ScheduleReplace(id, doctorId, doctorName, stopReason));
        }
        return 0;
    }

    @Async
    @Transactional
    public synchronized void syncHisDoctorPlan() {
        Date now = new Date();
        String startDate = DateUtils.parseDateToStr("yyyy-MM-dd", now);
        String endDate = DateUtils.parseDateToStr("yyyy-MM-dd", DateUtils.addDays(now, 7));
        syncHisDoctorPlan(startDate, endDate);
    }

    @Async
    @Transactional
    public synchronized void syncHisDoctorPlan(String startDate, String endDate) {
        long begin = System.currentTimeMillis();
        List<Doctor> doctorList = this.doctorService.list();
        if (this.redisCache.getCacheObject(syncHisDoctorPlanKey) != null) {
            log.info("HIS 排班同步任务正在执行，本次跳过，startDate={}，endDate={}", startDate, endDate);
            return;
        }
        this.redisCache.setCacheObject(syncHisDoctorPlanKey, 1, 10, TimeUnit.MINUTES);
        try {
            if (doctorList != null) {
                try {
                    if (!doctorList.isEmpty()) {
                        log.info("正在同步HIS排班计划！医生数量：{}", doctorList.size());
                        doctorList.forEach(doctor -> {
                            DoctorPlanDTO dto = new DoctorPlanDTO();
                            dto.setDoctorHisId(doctor.getHisDoctorId());
                            dto.setStartDate(startDate);
                            dto.setEndDate(endDate);
                            List<DoctorRegisterPlan> planList = this.wrapperHisRemoteService.getDoctorPlan(dto);
                            if (planList != null) {
                                log.info("正在同步HIS排班计划！医生ID：{},排班数据总数：{}", doctor.getHisDoctorId(), planList.size());
                                planList.forEach(plan -> {
                                    DoctorPlanDTO psDto = new DoctorPlanDTO();
                                    psDto.setDoctorHisId(plan.getDoctorHisId());
                                    psDto.setDepartmentHisId(plan.getDepartmentHisId());
                                    psDto.setStartDate(plan.getDate());
                                    psDto.setEndDate(plan.getDate());
                                    Department department = this.departmentService.getDepartmentByHisId(plan.getDepartmentHisId());
                                    List<DoctorRegisterSource> doctorRegisterSourceList = this.wrapperHisRemoteService.getDoctorPlanSource(psDto);
                                    if (doctorRegisterSourceList == null || doctorRegisterSourceList.isEmpty()) {
                                        log.warn("HIS 发回排班详情数据为空，doctorHisId={}，departmentHisId={}，date={}", psDto.getDoctorHisId(), psDto.getDepartmentHisId(), psDto.getStartDate());
                                        return;
                                    }
                                    ScheduleInfo scheduleInfo = convertByHis(plan, doctorRegisterSourceList.get(0), doctor, department);
                                    if (scheduleInfo.getVisitType() == 0) {
                                        List<DoctorRegisterSource> amNoUseList = doctorRegisterSourceList.stream().filter(s -> {
                                            return s.getRemainCanUse() == 1 && getTimePeriod(s.getStartTime()) == 1;
                                        }).collect(Collectors.toList());
                                        List<DoctorRegisterSource> pmNoUseList = doctorRegisterSourceList.stream().filter(s2 -> {
                                            return s2.getRemainCanUse() == 1 && getTimePeriod(s2.getStartTime()) == 2;
                                        }).collect(Collectors.toList());
                                        List<DoctorRegisterSource> nightNoUseList = doctorRegisterSourceList.stream().filter(s3 -> {
                                            return s3.getRemainCanUse() == 1 && getTimePeriod(s3.getStartTime()) == 3;
                                        }).collect(Collectors.toList());
                                        syncHisSaveDbTimeRange(amNoUseList, scheduleInfo, doctor, department, 1);
                                        syncHisSaveDbTimeRange(pmNoUseList, scheduleInfo, doctor, department, 2);
                                        syncHisSaveDbTimeRange(nightNoUseList, scheduleInfo, doctor, department, 3);
                                        return;
                                    }
                                    List<DoctorRegisterSource> noUseList = doctorRegisterSourceList.stream().filter(s4 -> {
                                        return s4.getRemainCanUse() == 1;
                                    }).collect(Collectors.toList());
                                    syncHisSaveDb(scheduleInfo, noUseList, doctor, department);
                                });
                            }
                        });
                    }
                } catch (Exception ex) {
                    log.error("同步his plan 异常！", ex);
                    this.redisCache.deleteObject(syncHisDoctorPlanKey);
                    return;
                }
            }
            this.redisCache.deleteObject(syncHisDoctorPlanKey);
            log.info("结束同步 HIS 排班计划，doctorCount={}，startDate={}，endDate={}，耗时={}ms", doctorList == null ? 0 : doctorList.size(), startDate, endDate, System.currentTimeMillis() - begin);
        } catch (Throwable th) {
            this.redisCache.deleteObject(syncHisDoctorPlanKey);
            throw th;
        }
    }

    @Transactional(rollbackFor = Exception.class)
    public void syncHisSaveDbTimeRange(List<DoctorRegisterSource> amNoUseList, ScheduleInfo scheduleInfo, Doctor doctor, Department department, Integer visitType) {
        if (amNoUseList == null || amNoUseList.isEmpty()) {
            return;
        }
        ScheduleInfo scheduleInfoAm = new ScheduleInfo();
        BeanUtils.copyProperties(scheduleInfo, scheduleInfoAm);
        scheduleInfoAm.setVisitType(visitType);
        syncHisSaveDb(scheduleInfoAm, amNoUseList, doctor, department);
    }

    @Transactional(rollbackFor = Exception.class)
    public void syncHisSaveDb(ScheduleInfo scheduleInfo, List<DoctorRegisterSource> noUseList, Doctor doctor, Department department) {
        ArrayList arrayList = new ArrayList();
        ScheduleInfo existInfo = getScheduleInfo(doctor.getId(), scheduleInfo.getVisitType(), scheduleInfo.getVisitDate(), department.getId());
        if (existInfo != null) {
            scheduleInfo.setId(existInfo.getId());
            this.scheduleDetailService.delByInfoId(existInfo.getId());
        }
        if (noUseList == null || noUseList.isEmpty()) {
            return;
        }
        Integer total = noUseList.stream().mapToInt(DoctorRegisterSource::getTotalNums).sum();
        scheduleInfo.setTotalNum(total);
        scheduleInfo.setRemainNum(scheduleInfo.getTotalNum());
        saveOrUpdate(scheduleInfo);
        if (scheduleInfo.getRemainNum() <= 0) {
            return;
        }
        noUseList.forEach(source -> {
            arrayList.add(convertDetailByHis(scheduleInfo, source));
        });
        this.scheduleDetailService.saveBatch(arrayList);
    }

    private ScheduleDetail convertDetailByHis(ScheduleInfo scheduleInfo, DoctorRegisterSource doctorRegisterSource) {
        ScheduleDetail t = new ScheduleDetail();
        t.setScheduleId(scheduleInfo.getId());
        t.setVisitType(scheduleInfo.getVisitType());
        t.setBeginTime(DateUtils.dateTime("HH:mm", doctorRegisterSource.getStartTime()));
        t.setEndTime(DateUtils.dateTime("HH:mm", doctorRegisterSource.getEndTime()));
        t.setTotalNum(doctorRegisterSource.getTotalNums());
        t.setRemainNum(t.getTotalNum());
        t.setLockNum(0);
        t.setStatus(0);
        t.setUniqueidentifier(doctorRegisterSource.getUniqueidentifier());
        return t;
    }

    private ScheduleInfo convertByHis(DoctorRegisterPlan registerPlan, DoctorRegisterSource drs, Doctor doctor, Department department) {
        ScheduleInfo scheduleInfo = new ScheduleInfo();
        scheduleInfo.setDoctorId(doctor.getId());
        scheduleInfo.setDoctorName(doctor.getDoctorName());
        scheduleInfo.setDeptId(department.getId());
        scheduleInfo.setDeptName(department.getDeptName());
        scheduleInfo.setRegType(0);
        scheduleInfo.setRegTypeId(registerPlan.getDoctorsessTypeId());
        scheduleInfo.setRegTypeName("互联网医院挂号");
        scheduleInfo.setVisitDate(DateUtils.parseDate(registerPlan.getDate()));
        scheduleInfo.setVisitType(Integer.valueOf(registerPlan.getAmOrPm().equals("a") ? 1 : registerPlan.getAmOrPm().equals("p") ? 2 : 0));
        scheduleInfo.setBeginTime(DateUtils.dateTime("HH:mm", registerPlan.getStartTime()));
        scheduleInfo.setEndTime(DateUtils.dateTime("HH:mm", registerPlan.getEndTime()));
        scheduleInfo.setSpecial(Integer.valueOf(registerPlan.getDoctorsessTypeCode().equals("0") ? 0 : 1));
        scheduleInfo.setRegFee(drs.getRegFee());
        scheduleInfo.setCheckFee(drs.getCheckupFee());
        scheduleInfo.setTotalNum(drs.getTotalNums());
        scheduleInfo.setRemainNum(drs.getTotalNums());
        scheduleInfo.setIntervalMin(30);
        return scheduleInfo;
    }
}
