package com.hospital.server.service.weapp;

import cn.hutool.core.date.DateField;
import cn.hutool.core.date.DatePattern;
import cn.hutool.core.date.DateUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.hospital.server.config.security.User;
import com.hospital.server.core.Assert;
import com.hospital.server.core.IntHelper;
import com.hospital.server.core.PaginationResult;
import com.hospital.server.mapper.*;
import com.hospital.server.model.Department;
import com.hospital.server.model.Doctor;
import com.hospital.server.model.Follow;
import com.hospital.server.model.ScheduleDetail;
import com.hospital.server.vo.app.DoctorControllerVO;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.text.SimpleDateFormat;
import java.util.*;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
public class DoctorService extends ServiceImpl<DoctorMapper, Doctor> {
    private final DepartmentMapper departmentMapper;
    private final ScheduleDetailMapper scheduleDetailMapper;
    private final ScheduleInfoMapper scheduleInfoMapper;
    private final FollowMapper followMapper;

    public DoctorService(DepartmentMapper departmentMapper, ScheduleDetailMapper scheduleDetailMapper, ScheduleInfoMapper scheduleInfoMapper, FollowMapper followMapper) {
        this.departmentMapper = departmentMapper;
        this.scheduleDetailMapper = scheduleDetailMapper;
        this.scheduleInfoMapper = scheduleInfoMapper;
        this.followMapper = followMapper;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public PaginationResult<Doctor> list(Integer departmentId, Integer pageIndex, Integer special) {
        List<Doctor> doctors;
        if (IntHelper.nonNull(departmentId)) {
            Department department = this.departmentMapper.selectById(departmentId);
            doctors = department == null ? Collections.emptyList() : getBaseMapper().selectListByDepartmentDoctorOutpatient(department.getHisDeptId(),0, null, null, null, null);
        } else {
            doctors = list(new LambdaQueryWrapper<Doctor>().eq(Doctor::getStatus, 0).orderByAsc(Doctor::getIseq));
        }
        int pageSize = 10;
        int fromIndex = Math.min((pageIndex - 1) * pageSize, doctors.size());
        int toIndex = Math.min(fromIndex + pageSize, doctors.size());
        return PaginationResult.newInstance(Long.valueOf(doctors.size()), doctors.subList(fromIndex, toIndex), pageIndex, pageSize);
    }

    public PaginationResult<Doctor> listFollow(Integer userId, Integer pageIndex) {
        IPage<Doctor> page = this.baseMapper.selectFollowPage(new Page(pageIndex.intValue(), 10), userId);
        return PaginationResult.newInstance(Long.valueOf(page.getTotal()), page.getRecords(), pageIndex, 10);
    }

    public Doctor detail(Integer id) {
        Assert.isTrue(IntHelper.nonNull(id), "医生ID参数不能为空");
        Doctor doctor = this.baseMapper.selectById(id);
        Assert.notNull(doctor, "医生信息未找到");
        return doctor;
    }

    public DoctorControllerVO.DetailByMoreRes detailByMore(Integer doctorId, User user) {
        Assert.isTrue(IntHelper.nonNull(doctorId), "医生ID参数不能为空");
        Doctor doctor = this.baseMapper.selectById(doctorId);
        Assert.notNull(doctor, "医生信息未找到");
        DoctorControllerVO.DetailByMoreRes data = new DoctorControllerVO.DetailByMoreRes();
        data.setDoctor(doctor);
        Date now = new Date();
        Date dateFrom = DateUtil.beginOfDay(now);
        Date dateThru = DateUtil.endOfDay(DateUtil.offset(now, DateField.DAY_OF_YEAR, 6));
        String hisDeptId = doctor.getHisDeptId();
        Department department = this.departmentMapper.selectByHisDeptId(hisDeptId);
        data.setDepartment(department);
        List<DoctorControllerVO.ScheduleInfoVO> infos = this.scheduleInfoMapper.selectWithDoctorDetail(doctorId, dateFrom, dateThru);
        Map<Integer, DoctorControllerVO.ScheduleInfoVO> infoMaps = infos.stream().collect(Collectors.toMap(DoctorControllerVO.ScheduleInfoVO::getId, Function.identity()));
        SimpleDateFormat sdf = new SimpleDateFormat(DatePattern.PURE_DATE_PATTERN);
        Map<String, DoctorControllerVO.ScheduleInfoVO> infoMapWithDay = infos.stream().collect(Collectors.toMap(info -> {
            return String.format("%s_%s", sdf.format(info.getVisitDate()), info.getVisitType());
        }, Function.identity(), (i1, i2) -> {
            return i2;
        }));
        List<DoctorControllerVO.ScheduleDetailVO> details = this.scheduleDetailMapper.selectWithDoctorDetail(doctorId, dateFrom, dateThru);
        details.stream().sorted(Comparator.comparing(ScheduleDetail::getBeginTime)).forEach(detail -> {
            Integer scheduleId = detail.getScheduleId();
            if (infoMaps.containsKey(scheduleId)) {
                infoMaps.get(scheduleId).getDetails().add(detail);
            }
        });
        String[] weekDays = {"周日", "周一", "周二", "周三", "周四", "周五", "周六"};
        List<DoctorControllerVO.ScheduleDay> days = new ArrayList<>();
        SimpleDateFormat dateFormat = new SimpleDateFormat("MM-dd");
        SimpleDateFormat dateFormat2 = new SimpleDateFormat("yyyy-MM-dd");
        Date dateBeginOfDay = DateUtil.beginOfDay(now);
        while (true) {
            Date current = dateBeginOfDay;
            if (current.compareTo(dateThru) >= 0) {
                break;
            }
            DoctorControllerVO.ScheduleDay day = new DoctorControllerVO.ScheduleDay();
            day.setDate(dateFormat.format(current));
            day.setDateDetail(dateFormat2.format(current));
            Calendar cal = Calendar.getInstance();
            cal.setTime(current);
            int weekIndex = cal.get(7) - 1;
            if (weekIndex < 0) {
                weekIndex = 0;
            }
            day.setWeek(weekDays[weekIndex]);
            List<DoctorControllerVO.ScheduleInfoVO> dayInfos = new ArrayList<>();
            String key1 = String.format("%s_1", sdf.format(current));
            DoctorControllerVO.ScheduleInfoVO infoType1 = infoMapWithDay.get(key1);
            if (Objects.isNull(infoType1)) {
                infoType1 = DoctorControllerVO.ScheduleInfoVO.empty(1);
            }
            dayInfos.add(infoType1);
            String key2 = String.format("%s_2", sdf.format(current));
            DoctorControllerVO.ScheduleInfoVO infoType2 = infoMapWithDay.get(key2);
            if (Objects.isNull(infoType2)) {
                infoType2 = DoctorControllerVO.ScheduleInfoVO.empty(2);
            }
            dayInfos.add(infoType2);
            String key3 = String.format("%s_3", sdf.format(current));
            DoctorControllerVO.ScheduleInfoVO infoType3 = infoMapWithDay.get(key3);
            if (Objects.isNull(infoType3)) {
                infoType3 = DoctorControllerVO.ScheduleInfoVO.empty(3);
            }
            dayInfos.add(infoType3);
            day.setInfos(dayInfos);
            days.add(day);
            dateBeginOfDay = DateUtil.offset(current, DateField.DAY_OF_YEAR, 1);
        }
        data.setDays(days);
        if (user != null) {
            int followCount = this.followMapper.countByDoctorId(user.getUserId(), doctorId);
            data.setFollow(followCount > 0);
        }
        return data;
    }

    public DoctorControllerVO.AppointmentConfirmRes appointmentConfirm(Integer id) {
        Assert.notNull(id, "医生ID参数不能为空");
        Doctor doctor = this.baseMapper.selectById(id);
        Assert.notNull(doctor, "医生信息未找到");
        String hisDeptId = doctor.getHisDeptId();
        Department department = this.departmentMapper.selectByHisDeptId(hisDeptId);
        DoctorControllerVO.AppointmentConfirmRes res = new DoctorControllerVO.AppointmentConfirmRes();
        res.setDepartment(department);
        res.setDoctor(doctor);
        return res;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public void follow(Integer userId, Integer doctorId) {
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.notNull(doctorId, "ID参数不能为空");
        Doctor doctor = this.baseMapper.selectById(doctorId);
        Assert.notNull(doctor, "ID对应信息未找到");
        LambdaQueryWrapper<Follow> query = (new LambdaQueryWrapper<Follow>().eq(Follow::getUserId, userId)).eq(Follow::getDoctorId, doctorId);
        Integer count = this.followMapper.selectCount(query);
        if (count.intValue() > 0) {
            return;
        }
        String hisDeptId = doctor.getHisDeptId();
        Department department = this.departmentMapper.selectByHisDeptId(hisDeptId);
        Assert.notNull(department, "部门数据未找到");
        Follow follow = new Follow();
        follow.setUserId(userId);
        follow.setDeptId(department.getId());
        follow.setDeptName(department.getDeptName());
        follow.setDoctorId(doctorId);
        follow.setDoctorName(doctor.getDoctorName());
        follow.setFollowTime(new Date());
        follow.setCreateBy("");
        follow.setCreateTime(new Date());
        follow.setUpdateBy("");
        follow.setUpdateTime(new Date());
        this.followMapper.insert(follow);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Transactional
    public void followCancel(Integer userId, Integer doctorId) {
        Assert.notNull(userId, "用户ID参数不能为空");
        Assert.notNull(doctorId, "ID参数不能为空");
        LambdaQueryWrapper<Follow> query = (new LambdaQueryWrapper<Follow>().eq(Follow::getUserId, userId)).eq(Follow::getDoctorId, doctorId);
        Integer count = this.followMapper.selectCount(query);
        if (count.intValue() < 0) {
            return;
        }
        this.followMapper.deleteByDoctorAndUser(doctorId, userId);
    }

    public List<Doctor> searchByName(String name) {
        if (!StringUtils.hasText(name)) {
            return null;
        }
        QueryWrapper<Doctor> queryWrapper = new QueryWrapper<>();
        queryWrapper.lambda().select(Doctor::getDoctorName, Doctor::getId, Doctor::getImageUrl);
        queryWrapper.lambda().likeRight(Doctor::getDoctorName, name);
        return list(queryWrapper);
    }
}
