<!--
 * @ Author: StephenChen
 * @ Create Time: 2022-02-15 11:29:53
 * @ Modified by: StephenChen
 * @ Modified time: 2022-02-15 11:30:24
 * @ Description: 就诊人 + 时间 选择器
 -->

<template>
  <view class="selected-wrapper">
    <!-- 患者选择 -->
    <view class="patient-wrapper" v-if="patientPicker">
      <template v-if="patient">
        <view class="patient-info">
          {{ $handleName(patient.name) }}（{{ $handleMobile(patient.mobile) }}）
        </view>
        <view class="patient-switch-btn" @click="showPatientListSelect()">
          更换
        </view>
      </template>
      <template v-else>
        <view class="patient-info">暂无就诊人（点击按钮添加就诊人）</view>
        <view class="patient-switch-btn" @click="gotoPatientCreatePage()">
          添加
        </view>
      </template>
    </view>

    <u-popup v-model="patientListShow" mode="bottom">
      <view class="patient-list-wrapper">
        <view class="title">
          <view class="left-label">选择就诊人</view>
          <view class="right-btn" @click="gotoPatientCreatePage()">
            +&nbsp;添加就诊人
          </view>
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

    <!-- 时间选择 -->
    <view class="date-time-wraper" v-if="datePicker">
      <view class="date-time-item" @click="dateFromShow = true">{{
        dateFrom || '开始时间'
      }}</view>
      <view class="date-time-item" @click="dateThruShow = true">{{
        dateThru || '截止时间'
      }}</view>
      <view class="query-btn" @click="searchBtnClick">查询</view>
    </view>

    <u-picker
      title="开始时间"
      mode="time"
      v-if="dateFromShow"
      v-model="dateFromShow"
      :params="timeParams"
      :defaultTime="currentTime"
      @confirm="dateFromConfirm"
    />
    <u-picker
      title="截止时间"
      mode="time"
      v-if="dateThruShow"
      v-model="dateThruShow"
      :params="timeParams"
      :defaultTime="currentTime"
      @confirm="dateThruConfirm"
    />
  </view>
</template>

<script>
import dayjs from 'dayjs';

export default {
  props: {
    patientPicker: {
      type: Boolean,
      default: true,
    },
    patient: {
      type: Object,
      default: null,
    },
    datePicker: {
      type: Boolean,
      default: true,
    },
    format: {
      type: String, // 日期格式
      default: 'YYYY-MM-DD',
    },
    dateFrom: {
      type: String,
      default: null,
    },
    dateThru: {
      type: String,
      default: null,
    },
  },
  data() {
    return {
      patientListShow: false,
      patientList: [],

      currentTime: dayjs().format('YYYY-MM-DD HH:mm:ss'),
      timeParams: { year: true, month: true, day: true },
      dateFromShow: false,
      dateThruShow: false,
    };
  },
  methods: {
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
      this.$emit('onGoCreatePatient');
      uni.navigateTo({ url: '/pages/hospital/patientCreate/patientCreate' });
    },
    patientSelect(patient) {
      this.patientListShow = false;
      if (!patient) return;
      this.$emit('selectedPatient', patient);
    },
    dateFromConfirm(date) {
      let { year, month, day } = date;
      this.$emit(
        'selectedDateFrom',
        dayjs(`${year}${month}${day}`, 'YYYYDDMM').format(this.format),
      );
    },
    dateThruConfirm(date) {
      let { year, month, day } = date;
      this.$emit(
        'selectedDateThru',
        dayjs(`${year}${month}${day}`, 'YYYYDDMM').format(this.format),
      );
    },
    searchBtnClick() {
      this.$emit('search');
    },
  },
};
</script>

<style lang="stylus" scoped>

.selected-wrapper {
  background-color: #3b71e8;
}

.patient-wrapper {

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

.date-time-wraper {
		padding: 0 32rpx 20rpx 32rpx;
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
</style>
