package com.xinhis.hospital.vo.app;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.xinhis.hospital.model.Department;
import com.xinhis.hospital.model.Doctor;
import com.xinhis.hospital.model.ScheduleDetail;
import com.xinhis.hospital.model.ScheduleInfo;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Objects;

/**
 * 医生主页、排班与挂号展示 VO。
 */
public interface DoctorControllerVO {
    @Data
    /**
     * 预约确认响应。
     */
    class AppointmentConfirmRes {
        /** 医生信息。 */
        private Doctor doctor;
        /** 科室信息。 */
        private Department department;

    }

    @Data
    /**
     * 医生详情与更多排班响应。
     */
    class DetailByMoreRes {
        /** 医生信息。 */
        private Doctor doctor;
        /** 科室信息。 */
        private Department department;
        /** 排班日期列表。 */
        private List<ScheduleDay> days = new ArrayList();
        /** 是否关注。 */
        private boolean follow;

    }

    @Data
    /**
     * 排班日期分组。
     */
    class ScheduleDay {
        /** 日期描述。 */
        private String dateDetail;
        /** 日期。 */
        private String date;
        /** 星期。 */
        private String week;
        /** 排班信息列表。 */
        private List<ScheduleInfoVO> infos = new ArrayList();

    }

    @Data
    /**
     * 挂号排班日期。
     */
    class RegisterScheduleDay {
        /** 日期描述。 */
        private String dateDetail;
        /** 日期。 */
        private String date;
        /** 星期。 */
        private String week;
        /** 普通门诊余号。 */
        private Integer visitType1RemainNum;
        /** 专家门诊余号。 */
        private Integer visitType2RemainNum;
        /** 特需门诊余号。 */
        private Integer visitType3RemainNum;

    }

    @Data
    @EqualsAndHashCode(callSuper = false)
    @ToString(callSuper = false)
    /**
     * 排班信息展示。
     */
    class ScheduleInfoVO extends ScheduleInfo {
        /** 排班明细列表。 */
        private List<ScheduleDetailVO> details = new ArrayList();

        /** 生成空排班占位。 */
        public static ScheduleInfoVO empty(Integer visitType) {
            ScheduleInfoVO vo = new ScheduleInfoVO();
            vo.setId(0);
            vo.setVisitType(visitType);
            return vo;
        }

        @JsonProperty("allowAppointment")
        private boolean isAllowAppointment() {
            return true;
        }
    }

    @Data
    @EqualsAndHashCode(callSuper = false)
    @ToString(callSuper = false)
    /**
     * 排班明细展示。
     */
    class ScheduleDetailVO extends ScheduleDetail {
        @JsonProperty("beginTimeDisplay")
        /** 开始时间展示。 */
        private String getBeginTimeDisplay() {
            Date time = getBeginTime();
            SimpleDateFormat dateFormat = new SimpleDateFormat("HH:mm");
            return dateFormat.format(time);
        }

        @JsonProperty("endTimeDisplay")
        /** 结束时间展示。 */
        private String getEndTimeDisplay() {
            Date time = getEndTime();
            SimpleDateFormat dateFormat = new SimpleDateFormat("HH:mm");
            return dateFormat.format(time);
        }

        @JsonProperty("allowQuantity")
        /** 可预约数量。 */
        private int getAllowQuantity() {
            Integer remainNum = getRemainNum();
            if (Objects.isNull(remainNum) || remainNum.intValue() < 0) {
                remainNum = 0;
            }
            if (remainNum.intValue() > 0) {
                return remainNum.intValue();
            }
            return 0;
        }

        @JsonProperty("allowAppointment")
        /** 是否允许预约。 */
        private boolean isAllowAppointment() {
            return true;
        }
    }
}
