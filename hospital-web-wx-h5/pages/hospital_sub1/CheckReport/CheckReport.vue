<template>
  <view class="check-report-page">
    <view class="patient-wrapper">
      <template v-if="patient">
        <view class="patient-info"
          >{{ $handleName(patient.name) }}（{{
            $handleMobile(patient.mobile)
          }}）</view
        >
        <view class="patient-switch-btn" @click="showPatientListSelect()"
          >更换</view
        >
      </template>
      <template v-else>
        <view class="patient-info">暂无就诊人（点击按钮添加就诊人）</view>
        <view class="patient-switch-btn" @click="gotoPatientCreatePage()"
          >添加</view
        >
      </template>
    </view>

    <view class="date-time-wraper">
      <view class="date-time-item" @click="dateFromShow = true">{{
        dateFrom || "开始时间"
      }}</view>
      <view class="date-time-item" @click="dateThruShow = true">{{
        dateThru || "截止时间"
      }}</view>
      <view class="query-btn" @click="searchBtnClick">查询</view>
    </view>

    <u-picker
      @confirm="dateFromConfirm"
      title="开始时间"
      :defaultTime="currentTime"
      mode="time"
      v-if="dateFromShow"
      v-model="dateFromShow"
      :params="timeParams"
    ></u-picker>
    <u-picker
      @confirm="dateThruConfirm"
      title="截止时间"
      :defaultTime="currentTime"
      mode="time"
      v-if="dateThruShow"
      v-model="dateThruShow"
      :params="timeParams"
    ></u-picker>

    <view class="tab-wrapper">
      <view
        @click="currentTabChange('CHECK')"
        :class="['tab-item', currentTab === 'CHECK' ? 'active' : null]"
        >检验结果</view
      >
      <view
        @click="currentTabChange('TEST')"
        :class="['tab-item', currentTab === 'TEST' ? 'active' : null]"
        >检查结果</view
      >
    </view>
    <view class="tab-container" v-if="currentTab === 'CHECK'">
      <view class="check-list-wrapper">
        <view style="padding: 180rpx" v-if="!list || list.length === 0">
          <u-empty text="抱歉，暂无检验结果数据" mode="list"></u-empty>
        </view>

        <view
          class="row-wrapper"
          v-for="(item, index) in list"
          :key="index"
          @click="gotoDetail(item)"
        >
          <view class="title">
            <view class="dept-name">{{ item.inspectName }}</view>
            <view
              :class="[
                'payment-status',
                'red',
                { green: item.inspectStatus == 3 },
              ]"
              >{{ inspectStatusOps[item.inspectStatus] }}</view
            >
          </view>
          <view class="content">
            <view class="des-row">
              <view class="label">检查时间：</view>
              <view class="val">{{ item.inspectTime }}</view>
            </view>
            <view class="des-row">
              <view class="label">报告时间：</view>
              <view class="val">{{ item.reportTime }}</view>
            </view>
            <view class="des-row">
              <view class="label">送检科室：</view>
              <view class="val">{{ item.deptName }}</view>
            </view>
            <view class="des-row">
              <view class="label">医生：</view>
              <view class="val">{{ item.doctorName }}</view>
            </view>
            <view class="des-row">
              <view class="label">执行科室：</view>
              <view class="val">{{ item.exeDeptName }}</view>
            </view>
          </view>
          <view class="ai-action-wrapper">
            <view
              class="ai-analysis-btn"
              hover-class="ai-analysis-btn-active"
              @click.stop="goAI(item)"
              >AI分析</view
            >
          </view>

        </view>
      </view>
    </view>
    <view class="tab-container" v-if="currentTab === 'TEST'">
      <view class="check-list-wrapper">
        <view v-if="!listTest || listTest.length === 0" style="padding: 180rpx">
          <u-empty text="抱歉，暂无检查结果数据" mode="list"></u-empty>
        </view>
        <view
          class="row-wrapper"
          v-for="(item, index) in listTest"
          :key="index"
          @click="gotoDetailTest(item)"
        >
          <view class="title">
            <view class="dept-name">{{ item.checkName }}</view>
            <view
              :class="[
                'payment-status',
                'red',
                { green: item.checkStatus == 3 },
              ]"
              >{{ checkStatusOps[item.checkStatus] }}</view
            >
          </view>
          <view class="content">
            <view class="des-row">
              <view class="label">检查时间：</view>
              <view class="val">{{ item.checkTime }}</view>
            </view>
            <view class="des-row">
              <view class="label">报告时间：</view>
              <view class="val">{{ item.reportTime }}</view>
            </view>
            <view class="des-row">
              <view class="label">送检科室：</view>
              <view class="val">{{ item.deptName }}</view>
            </view>
            <view class="des-row">
              <view class="label">医生：</view>
              <view class="val">{{ item.doctorName }}</view>
            </view>
            <view class="des-row">
              <view class="label">执行科室：</view>
              <view class="val">{{ item.exeDeptName }}</view>
            </view>
          </view>
        </view>
      </view>
    </view>

    <u-popup v-model="patientListShow" mode="bottom">
      <view class="patient-list-wrapper">
        <view class="title">
          <view class="left-label">选择就诊人</view>
          <view class="right-btn" @click="gotoPatientCreatePage()"
            >+&nbsp;添加就诊人</view
          >
        </view>
        <view
          class="patient-empty"
          v-if="!patientList || patientList.length === 0"
        >
          暂无就诊人，请添加
        </view>
        <view
          class="patient"
          v-for="patient in patientList"
          :key="patient.id"
          @click="patientSelect(patient)"
        >
          <view class="name">
            {{ $handleName(patient.name) }}
            <view class="cardNo">（{{ $handleCardNo(patient.cardNo) }}）</view>
          </view>
        </view>
      </view>
    </u-popup>
  </view>
</template>

<script>
function formatDate(date, hhmmss) {
  var d = new Date(date),
    month = "" + (d.getMonth() + 1),
    day = "" + d.getDate(),
    year = d.getFullYear(),
    hours = "" + d.getHours(),
    minutes = "" + d.getMinutes(),
    seconds = "" + d.getSeconds();

  if (month.length < 2) month = "0" + month;
  if (day.length < 2) day = "0" + day;

  if (hours.length < 2) hours = "0" + hours;
  if (minutes.length < 2) minutes = "0" + minutes;
  if (seconds.length < 2) seconds = "0" + seconds;

  if (hhmmss) {
    return (
      [year, month, day].join("-") + " " + [hours, minutes, seconds].join(":")
    );
  } else {
    return [year, month, day].join("-");
  }
}
import { reportCmPV_YL } from "../../../utils/cloudMonitorHelper";
const monitor = require("../../../utils/alipayLogger.js");
import dayjs from "dayjs";
export default {
  data() {
    return {
      patientListShow: false,
      patientList: [],
      patient: null,

      list: [],
      inspectStatusOps: {
        1: "未开始",
        2: "进行中",
        3: "已完成",
      },
      currentTime: formatDate(new Date(), true),
      dateFromShow: false,
      dateThruShow: false,
      timeParams: {
        year: true,
        month: true,
        day: true,
      },
      dateFrom: dayjs().subtract(1, "month").format("YYYY-MM-DD"),
      dateThru: dayjs().add(1, "month").format("YYYY-MM-DD"),

      currentTab: "CHECK", // CHECK, TEST

      listTest: [],
      checkStatusOps: {
        1: "未开始",
        2: "进行中",
        3: "已完成",
      },
    };
  },
  onPullDownRefresh() {
    if (this.currentTab === "CHECK") {
      this.fetchData();
    } else {
      this.fetchDataTest();
    }
  },
  onLoad(options) {
    reportCmPV_YL({ title: "报告查询", options });
    monitor.api({ api: "报告查询", success: true, c1: "taSR_YL", time: 200 });
    let { type } = options || {};
    if (type) {
      this.currentTab = type;
    }
  },
  methods: {
    gotoDetail(item) {
      if (!item) {
        return;
      }
      let { inspectId, inspectName } = item;
      uni.navigateTo({
        url: `/pages/hospital_sub1/CheckReportDetail/CheckReportDetail?inspectId=${inspectId}&checkReportName=${inspectName}`,
      });
    },
    gotoDetailTest(item) {
      if (!item) {
        return;
      }
      let { checkId, checkName } = item;
      uni.navigateTo({
        url: `/pages/hospital_sub1/TestReportDetail/TestReportDetail?checkId=${checkId}&checkName=${checkName}`,
      });
    },
    dateFromConfirm(date) {
      let { year, month, day } = date;
      this.dateFrom = `${year}-${month}-${day}`;
    },
    dateThruConfirm(date) {
      let { year, month, day } = date;
      this.dateThru = `${year}-${month}-${day}`;
    },
    fetchData() {
      this.$u.api
        .checkResultList({
          patientId: this.patient ? this.patient.id : null,
          dateFrom: this.dateFrom,
          dateThru: this.dateThru,
          patientFrom: 0,
        })
        .then((res) => {
          uni.stopPullDownRefresh();
          if (res && res.succeed) {
            let { list, patient } = res.data;
            this.list = list || [];
            this.patient = patient;

            // 无就诊人提醒
            this.$warnPatient(this.patient);
          }
        })
        .catch((e) => {
          uni.stopPullDownRefresh();
        });
    },
    fetchDataTest() {
      this.$u.api
        .testResultList({
          patientId: this.patient ? this.patient.id : null,
          dateFrom: this.dateFrom,
          dateThru: this.dateThru,
          patientFrom: 0,
        })
        .then((res) => {
          uni.stopPullDownRefresh();
          if (res && res.succeed) {
            let { list, patient } = res.data;
            this.listTest = list || [];
            this.patient = patient;

            // 无就诊人提醒
            this.$warnPatient(this.patient);
          }
        })
        .catch((e) => {
          uni.stopPullDownRefresh();
        });
    },
    showPatientListSelect() {
      this.fetchPatientList();
      this.patientListShow = true;
    },
    fetchPatientList() {
      this.$u.api.patientListAll({}).then((res) => {
        if (res && res.succeed) {
          this.patientList = res.data || [];
        }
      });
    },
    gotoPatientCreatePage() {
      this.patientListShow = false;
      uni.navigateTo({
        url: "/pages/hospital/patientCreate/patientCreate",
      });
    },
    patientSelect(patient) {
      this.patientListShow = false;
      if (!patient) {
        return;
      }
      this.patient = patient;
      if (this.currentTab === "CHECK") {
        this.fetchData();
      } else {
        this.fetchDataTest();
      }
    },
    searchBtnClick() {
      if (this.currentTab === "CHECK") {
        this.fetchData();
      } else {
        this.fetchDataTest();
      }
    },
    currentTabChange(tab) {
      this.currentTab = tab;
      if (this.currentTab === "CHECK" && this.list.length === 0) {
        this.fetchData();
      }
      if (this.currentTab === "TEST" && this.listTest.length === 0) {
        this.fetchDataTest();
      }
    },
    goAI(row) {
      uni.navigateTo({
        url: `/pages/chat/chat?type=${2}&bizId=${row.inspectId}&inspectName=${
          row.inspectName
        }`,
      });
    },
  },
  onShow() {
    if (this.currentTab === "CHECK") {
      this.fetchData();
    } else {
      this.fetchDataTest();
    }
  },
};
</script>

<style lang="stylus">
$ai-primary = #3b71e8
$ai-primary-soft = rgba(59, 113, 232, 0.08)
$ai-primary-active = rgba(59, 113, 232, 0.16)
$ai-primary-shadow = rgba(59, 113, 232, 0.16)
$ai-space-md = 32rpx
$ai-space-sm = 16rpx
$ai-border-size = 2rpx
$ai-pill-radius = 32rpx
$ai-pill-min-width = 160rpx
$ai-shadow-blur = 20rpx
$ai-font-size = 14PX

.check-report-page {
	background-color: #fafafa;
	min-height: 100vh;
	.tab-wrapper {
		overflow: hidden;
		.tab-item {
			padding: 20rpx 0;
			background-color: #eee;
			width: 50%;
			float: left;
			text-align: center;
			&.active {
				background-color: #fff;
				color: #3b71e8;
			}
		}
	}
	.date-time-wraper {
		padding: 0 32rpx 20rpx 32rpx;
		background-color: #3b71e8;
		color: #fff;
		display: flex;
		.date-time-item {
			flex: 1;
			text-align: center;
			box-sizing: border-box;
			border: solid 2rpx #fff;
			border-radius: 8rpx;
			padding: 10rpx 0;
			display: inline-block;
			margin-right: 16rpx;
		}
		.query-btn {
			width: 140rpx;
			text-align: center;
			background-color: #fff;
			color: #3b71e8;
			padding: 10rpx 0;
			float: right;
			border-radius: 4rpx;
		}
	}
	.empty-list {
		display flex
		height 750rpx
		width 100%
		justify-content center
		align-items center
		flex-direction column
		color #666
		font-size 14PX
	}
	.patient-wrapper {
		background-color: #3b71e8;
		color: #fff;
		padding: 20rpx 32rpx;
		font-size: 14PX;
		overflow: hidden;
		.patient-switch-btn {
			width: 140rpx;
			text-align: center;
			background-color: #fff;
			color: #3b71e8;
			padding: 10rpx 0;
			float: right;
			border-radius: 4rpx;
		}
		.patient-info {
			width: calc(100% - 150rpx);
			overflow: hidden;
			text-overflow: ellipsis;
			white-space: nowrap;
			float: left;
			padding-top: 10rpx;
		}
	}

	.patient-list-wrapper {
		min-height 700rpx
		height 700rpx
		overflow-y scroll
		padding-bottom 40rpx
		box-sizing border-box
		.patient-empty {
			text-align: center;
			color: #666;
			font-size: 14PX;
			padding: 40rpx 0;
		}
		.title {
			color: #666;
			font-size: 14PX;
			border-bottom: solid 1rpx #ddd;
			padding: 32rpx;
			box-sizing: border-box;
			.left-label {
				width: calc(100% - 150rpx);
				display: inline-block;
			}
			.right-btn {
				color: blue;
				font-size: 12PX;
				width: 150rpx;
				display: inline-block;
				text-align: right;
			}
		}
		.patient {
			padding 32rpx
			background-color #fff
			&:not(:last-child) {
				border-bottom dashed 1rpx #ddd
			}
			.name {
				font-size 14PX
			}
			.cardNo {
				font-size 12PX
				color #666
				display inline-block
			}
		}
	}

	.check-list-wrapper {
		.row-wrapper {
			box-shadow: 0 0 16rpx 1rpx rgba(0, 0, 0, 0.1);
			margin-bottom: 32rpx;
			background-color: #fff;
			.title {
				padding: 32rpx;
				overflow: hidden;
				border-bottom: solid 2rpx #ddd;
				.dept-name {
					font-size: 16PX;
					overflow: hidden;
					text-overflow: ellipsis;
					white-space: nowrap;
					width: 80%;
					float: left;
				}
				.payment-status {
					width: 20%;
					float: right;
					text-align: right;
					&.red {
						color: red;
					}
					&.green {
						color: green;
					}
				}
			}
			.content {
				padding: 32rpx;
				.des-row {
					margin-bottom: 16rpx;
					.label {
						display: inline-block;
						color: #666;
					}
					.val {
						margin-left: 32rpx;
						display: inline-block;
						&.red {
							color: red;
						}
					}
				}
				.item-content {
					background-color: #eee;
					padding: 32rpx;
					margin-top: 32rpx;
					.item-content-row {
						color: #666;
						&:not(:last-child) {
							margin-bottom: 16rpx
						}
					}
				}
				.btn-wrapper {
					overflow: hidden;
					margin-top: 32rpx;
					.payment-btn {
						background-color: #3b71e8;
						color: #fff;
						padding: 16rpx 32rpx;
						border-radius: 8rpx;
						float: right;
					}
				}
			}
			.ai-action-wrapper {
				padding: 0 $ai-space-md $ai-space-md;
				overflow: hidden;
				.ai-analysis-btn {
					float: right;
					min-width: $ai-pill-min-width;
					box-sizing: border-box;
					padding: $ai-space-sm $ai-space-md;
					border: solid $ai-border-size $ai-primary;
					border-radius: $ai-pill-radius;
					background-color: $ai-primary-soft;
					color: $ai-primary;
					font-size: $ai-font-size;
					font-weight: 500;
					text-align: center;
					box-shadow: 0 $ai-space-sm $ai-shadow-blur $ai-primary-shadow;
					&.ai-analysis-btn-active {
						background-color: $ai-primary-active;
					}
				}
			}
		}
	}


}
</style>
