package com.hospital.server.vo.app;

import cn.hutool.core.collection.CollectionUtil;
import com.fasterxml.jackson.annotation.JsonProperty;
import com.hospital.server.model.Department;
import com.hospital.server.model.Doctor;
import com.hospital.server.model.Hospital;
import com.hospital.server.model.HospitalNotice;
import lombok.Data;
import org.apache.commons.lang3.StringUtils;

import java.util.*;
import java.util.stream.Collectors;

/**
 * 首页展示 VO。
 */
public interface HomeControllerVO {
    @Data
    /**
     * 首页数据响应。
     */
    class DataRes {
        /** 医院信息。 */
        private Hospital hospital;
        /** 公告列表。 */
        private List<HospitalNotice> noticeList;
        /** 科室列表。 */
        private List<Department> departments;
        /** 医生列表。 */
        private List<Doctor> doctors;
        /** 是否还有更多医生。 */
        private boolean doctorMore;
        /** 是否还有更多科室。 */
        private boolean departmentMore;

        public DataRes(final Hospital hospital, final List<HospitalNotice> noticeList, final List<Department> departments, final List<Doctor> doctors, final boolean doctorMore, final boolean departmentMore) {
            this.hospital = hospital;
            this.noticeList = noticeList;
            this.departments = departments;
            this.doctors = doctors;
            this.doctorMore = doctorMore;
            this.departmentMore = departmentMore;
        }

        public DataRes() {
        }

        public static DataResBuilder builder() {
            return new DataResBuilder();
        }

        @JsonProperty("noticeMsgList")
        /** 公告标题列表。 */
        public List<String> getNoticeMsgList() {
            if (Objects.isNull(this.noticeList) || CollectionUtil.isEmpty(this.noticeList)) {
                return new ArrayList();
            }
            return this.noticeList.stream().map((v0) -> {
                return v0.getTitle();
            }).collect(Collectors.toList());
        }

        @JsonProperty("bannerImages")
        /** 首页轮播图列表。 */
        public List<String> getBannerImages() {
            if (Objects.isNull(this.hospital) || StringUtils.isBlank(this.hospital.getImages())) {
                return new ArrayList();
            }
            return Arrays.stream(this.hospital.getImages().split(",")).filter((v0) -> {
                return StringUtils.isNotBlank(v0);
            }).collect(Collectors.toList());
        }

        public static class DataResBuilder {
            private Hospital hospital;
            private List<HospitalNotice> noticeList;
            private List<Department> departments;
            private List<Doctor> doctors;
            private boolean doctorMore;
            private boolean departmentMore;

            DataResBuilder() {
            }

            public DataResBuilder hospital(final Hospital hospital) {
                this.hospital = hospital;
                return this;
            }

            public DataResBuilder noticeList(final List<HospitalNotice> noticeList) {
                this.noticeList = noticeList;
                return this;
            }

            public DataResBuilder departments(final List<Department> departments) {
                this.departments = departments;
                return this;
            }

            public DataResBuilder doctors(final List<Doctor> doctors) {
                this.doctors = doctors;
                return this;
            }

            public DataResBuilder doctorMore(final boolean doctorMore) {
                this.doctorMore = doctorMore;
                return this;
            }

            public DataResBuilder departmentMore(final boolean departmentMore) {
                this.departmentMore = departmentMore;
                return this;
            }

            public DataRes build() {
                return new DataRes(this.hospital, this.noticeList, this.departments, this.doctors, this.doctorMore, this.departmentMore);
            }

            public String toString() {
                return "HomeControllerVO.DataRes.DataResBuilder(hospital=" + this.hospital + ", noticeList=" + this.noticeList + ", departments=" + this.departments + ", doctors=" + this.doctors + ", doctorMore=" + this.doctorMore + ", departmentMore=" + this.departmentMore + ")";
            }
        }
    }
}
