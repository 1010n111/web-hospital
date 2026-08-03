package com.hospital.server.controller;

import cn.hutool.core.date.DateField;
import cn.hutool.core.date.DateUtil;
import com.hospital.server.config.servlet.ResponseHelper;
import com.hospital.server.mapper.ScheduleDetailMapper;
import com.hospital.server.mapper.ScheduleInfoMapper;
import com.hospital.server.vo.app.DoctorControllerVO;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.text.SimpleDateFormat;
import java.util.*;

@RequestMapping({"/api/schedule"})
@RestController
public class ScheduleController {
    private static final Logger log = LoggerFactory.getLogger(ScheduleController.class);
    public static final String[] weekDays = {"周日", "周一", "周二", "周三", "周四", "周五", "周六"};

    @Autowired
    private ScheduleDetailMapper scheduleDetailMapper;

    @Autowired
    private ScheduleInfoMapper ScheduleInfoMapper;

    @Value("${schedule-days:7}")
    private Integer scheduleDays;

    /**
     * 查询指定日期和科室的排班医生列表。
     */
    @GetMapping({"/getScheduleDoctorList"})
    public Object getScheduleDoctorList(@RequestParam("visitDate") String visitDate, @RequestParam("deptId") Integer deptId, @RequestParam("visitType") Integer visitType) {
        log.info("请求/api/schedule/getScheduleDoctorList，visitDate:{}，deptId:{}，visitType:{}", visitDate, deptId, visitType);
        return ResponseHelper.succeed().data(this.ScheduleInfoMapper.selectScheduleDoctorList(visitDate, deptId, visitType));
    }

    /**
     * 查询科室可预约日期及余号信息。
     */
    @GetMapping({"/days"})
    public Object days(@RequestParam("deptId") Integer deptId) {
        log.info("请求/api/schedule/days，deptId:{}，scheduleDays:{}", deptId, this.scheduleDays);
        List<DoctorControllerVO.RegisterScheduleDay> days1;
        Map<Integer, Integer> vr;
        Date now = new Date();
        Date dateThru = DateUtil.endOfDay(DateUtil.offset(now, DateField.DAY_OF_YEAR, this.scheduleDays.intValue()));
        List<DoctorControllerVO.RegisterScheduleDay> days = new ArrayList<>();
        SimpleDateFormat dateFormat = new SimpleDateFormat("MM-dd");
        SimpleDateFormat dateFormat2 = new SimpleDateFormat("yyyy-MM-dd");
        String beginVisiDate = dateFormat2.format(now);
        String endVisiDate = dateFormat2.format(dateThru);
        List<Map<String, Object>> remainList = this.scheduleDetailMapper.selectRemainNumByDeptId(deptId, beginVisiDate, endVisiDate);
        Map<String, Map<Integer, Integer>> handleRemain = new HashMap<>();
        for (Map<String, Object> remainData : remainList) {
            String vd = remainData.get("visit_date").toString();
            if (!handleRemain.containsKey(vd)) {
                vr = new HashMap<>();
                handleRemain.put(vd, vr);
            } else {
                vr = handleRemain.get(vd);
            }
            Integer vt = Integer.valueOf(Integer.parseInt(remainData.get("visit_type").toString()));
            Integer remainNum = Integer.valueOf(Integer.parseInt(remainData.get("remain_num").toString()));
            vr.put(vt, remainNum);
        }
        Date dateBeginOfDay = DateUtil.beginOfDay(now);
        while (true) {
            Date current = dateBeginOfDay;
            if (current.compareTo(dateThru) >= 0) {
                break;
            }
            DoctorControllerVO.RegisterScheduleDay day = new DoctorControllerVO.RegisterScheduleDay();
            day.setDate(dateFormat.format(current));
            day.setDateDetail(dateFormat2.format(current));
            if (!handleRemain.containsKey(day.getDateDetail())) {
                day.setVisitType1RemainNum(0);
                day.setVisitType2RemainNum(0);
                day.setVisitType3RemainNum(0);
            } else {
                Map<Integer, Integer> vr2 = handleRemain.get(day.getDateDetail());
                Integer visitType1RemainNum = vr2.get(1);
                Integer visitType2RemainNum = vr2.get(2);
                Integer visitType3RemainNum = vr2.get(3);
                day.setVisitType1RemainNum(Integer.valueOf(visitType1RemainNum == null ? 0 : visitType1RemainNum.intValue()));
                day.setVisitType2RemainNum(Integer.valueOf(visitType2RemainNum == null ? 0 : visitType2RemainNum.intValue()));
                day.setVisitType3RemainNum(Integer.valueOf(visitType3RemainNum == null ? 0 : visitType3RemainNum.intValue()));
            }
            Calendar cal = Calendar.getInstance();
            cal.setTime(current);
            int weekIndex = cal.get(7) - 1;
            if (weekIndex < 0) {
                weekIndex = 0;
            }
            day.setWeek(weekDays[weekIndex]);
            days.add(day);
            dateBeginOfDay = DateUtil.offset(current, DateField.DAY_OF_YEAR, 1);
        }
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < days.size(); i++) {
            int mod = i % 7;
            if (mod == 0) {
                days1 = new ArrayList<>();
                arrayList.add(days1);
            } else {
                int dateNo = i / 7;
                days1 = (List) arrayList.get(dateNo);
            }
            days1.add(days.get(i));
        }
        log.info("科室可预约日期查询完成，deptId:{}，groupCount:{}", deptId, arrayList.size());
        return ResponseHelper.succeed().data(arrayList);
    }
}
