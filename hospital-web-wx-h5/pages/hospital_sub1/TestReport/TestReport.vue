<template>
  <!-- 检验报告 -->
  <view class="test-report-page">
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
        dateFrom || '开始时间'
      }}</view>
      <view class="date-time-item" @click="dateThruShow = true">{{
        dateThru || '截止时间'
      }}</view>
      <view class="query-btn" @click="fetchData">查询</view>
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

    <view class="check-list-wrapper">
      <view v-if="!list || list.length === 0" style="padding: 180rpx">
        <u-empty text="抱歉，暂无数据" mode="list"></u-empty>
      </view>
      <view
        class="row-wrapper"
        v-for="(item, index) in list"
        :key="index"
        @click="gotoDetail(item)"
      >
        <view class="title">
          <view class="dept-name">{{ item.checkName }}</view>
          <view
            :class="['payment-status', 'red', { green: item.checkStatus == 3 }]"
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
          {{ $handleName(patient.name) }} （{{
            $handleCardNo(patient.cardNo)
          }}）
        </view>
      </view>
    </u-popup>
  </view>
</template>

<script>
function formatDate(date, hhmmss) {
  var d = new Date(date),
    month = '' + (d.getMonth() + 1),
    day = '' + d.getDate(),
    year = d.getFullYear(),
    hours = '' + d.getHours(),
    minutes = '' + d.getMinutes(),
    seconds = '' + d.getSeconds();

  if (month.length < 2) month = '0' + month;
  if (day.length < 2) day = '0' + day;

  if (hours.length < 2) hours = '0' + hours;
  if (minutes.length < 2) minutes = '0' + minutes;
  if (seconds.length < 2) seconds = '0' + seconds;

  if (hhmmss) {
    return (
      [year, month, day].join('-') + ' ' + [hours, minutes, seconds].join(':')
    );
  } else {
    return [year, month, day].join('-');
  }
}

export default {
  data() {
    let now = new Date();
    now.setDate(now.getDate() - 30);

    return {
      patientListShow: false,
      patientList: [],
      patient: null,

      list: [],
      checkStatusOps: {
        1: '未开始',
        2: '进行中',
        3: '已完成',
      },
      currentTime: formatDate(new Date(), true),
      dateFromShow: false,
      dateThruShow: false,
      timeParams: {
        year: true,
        month: true,
        day: true,
      },
      dateFrom: formatDate(now, false),
      dateThru: formatDate(new Date(), false),
    };
  },
  onPullDownRefresh() {
    this.fetchData();
  },
  methods: {
    gotoDetail(item) {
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
        .testResultList({
          patientId: this.patient ? this.patient.id : null,
          dateFrom: this.dateFrom,
          dateThru: this.dateThru,
          patientFrom: 1,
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
        url: '/pages/hospital/patientCreate/patientCreate',
      });
    },
    patientSelect(patient) {
      this.patientListShow = false;
      if (!patient) {
        return;
      }
      this.patient = patient;
      this.fetchData();
    },
  },
  onShow() {
    this.fetchData();
  },
};
</script>

<style lang="stylus">
.test-report-page {
	background-color: #fafafa;
	min-height: 100vh;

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
		display flex height 750rpx width 100% justify-content center align-items center flex-direction column color #666 font-size 14PX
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
		min-height 700rpx height 700rpx overflow-y scroll padding-bottom 40rpx box-sizing border-box
		display: flex;
		flex-direction: column;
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

			height: 80rpx;
			display: inline-block;
			line-height: 80rpx;
			padding-left: 40rpx;
			border-bottom: 1rpx dashed  #ddd;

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
					width: 50%;
					float: left;
				}

				.payment-status {
					width: 50%;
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
		}
	}


}
</style>
