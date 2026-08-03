<template>
  <view class="out-patient-page">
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

    <view class="tab-wrapper">
      <view
        @click="currentTab = 'WAIT_PAYMENT'"
        :class="['tab-item', currentTab === 'WAIT_PAYMENT' ? 'active' : null]"
        >待支付</view
      >
      <view
        @click="currentTab = 'PAYMENT'"
        :class="['tab-item', currentTab === 'PAYMENT' ? 'active' : null]"
        >已支付</view
      >
    </view>
    <view class="tab-container" v-if="currentTab === 'WAIT_PAYMENT'">
      <view
        v-if="!waitPaymentList || waitPaymentList.length === 0"
        style="padding: 180rpx"
      >
        <u-empty text="抱歉，暂无数据" mode="list"></u-empty>
      </view>
      <view
        class="row-wrapper"
        v-for="(item, index) in waitPaymentList"
        :key="index"
        @click.stop="gotoDetail(item)"
      >
        <view class="title">
          <view class="dept-name">{{ item.respHisMzCharged.deptName }}</view>
          <!-- <view :class="['payment-status', item.isHasPayment ? 'green' : 'red']">{{item.isHasPayment ? '已支付' : '未支付'}}</view> -->
        </view>
        <view class="content">
          <view class="des-row">
            <view class="label">就诊医生：</view>
            <view class="val">{{ item.respHisMzCharged.doctorName }}</view>
          </view>
          <view class="des-row">
            <view class="label">单据ID：</view>
            <view class="val">{{ item.respHisMzCharged.feeBillId }}</view>
          </view>
          <view class="des-row">
            <view class="label">单据时间：</view>
            <view class="val">{{ item.respHisMzCharged.feeBillDate }}</view>
          </view>
          <view class="des-row">
            <view class="label">缴费金额：</view>
            <view class="val red">￥{{ item.respHisMzCharged.totalAmt }}</view>
          </view>
          <view class="btn-wrapper">
            <view
              v-if="item.showPaymentBtn"
              class="payment-btn"
              @click.stop="onPay(item.respHisMzCharged)"
              >立即支付</view
            >
          </view>
        </view>
      </view>
    </view>

    <view class="tab-container" v-if="currentTab === 'PAYMENT'">
      <view
        v-if="!paymentList || paymentList.length === 0"
        style="padding: 180rpx"
      >
        <u-empty text="抱歉，暂无数据" mode="list"></u-empty>
      </view>
      <view
        class="row-wrapper"
        v-for="(item, index) in paymentList"
        :key="index"
      >
        <view class="title">
          <view class="dept-name">{{ item.itemTypeName }}</view>
          <view :class="['payment-status', 'green']">已支付</view>
        </view>
        <view class="content">
          <view class="des-row">
            <view class="label">单据ID：</view>
            <view class="val">{{ item.billNo }}</view>
          </view>
          <view class="des-row">
            <view class="label">单据时间：</view>
            <view class="val">{{ item.billTime }}</view>
          </view>
          <view class="des-row">
            <view class="label">缴费金额：</view>
            <view class="val red">￥{{ item.famt }}</view>
          </view>

          <view
            class="item-content"
            v-if="item.children && item.children.length > 0"
          >
            <view
              class="item-content-row"
              v-for="c in item.children"
              :key="c.itemId"
            >
              <text class="left"
                >{{ c.itemName }} ( {{ c.itemUnit }} ) X
                {{ Number(c.itemNum | 0).toFixed() }}</text
              ><text class="right">￥{{ c.itemPrice }}</text>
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
import { paymentMixin } from '../../../common/payment';
import { reportCmPV_YL } from '../../../utils/cloudMonitorHelper';
const monitor = require('../../../utils/alipayLogger.js');
import dayjs from 'dayjs';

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
  mixins: [paymentMixin],
  data() {
    return {
      currentTab: 'WAIT_PAYMENT',
      patientListShow: false,
      patientList: [],

      patient: null,

      waitPaymentList: [],
      paymentList: [],

      currentTime: formatDate(new Date(), true),
      dateFromShow: false,
      dateThruShow: false,
      timeParams: {
        year: true,
        month: true,
        day: true,
      },
      dateFrom: dayjs().subtract(1, 'month').format('YYYY-MM-DD'),
      dateThru: dayjs().add(1, 'month').format('YYYY-MM-DD'),
    };
  },
  onPullDownRefresh() {
    this.fetchData();
  },
  watch: {
    currentTab() {
      this.fetchData();
    },
  },
  methods: {
    gotoDetail(item) {
      let { registerId } = item.respHisMzCharged || {};
      uni.navigateTo({
        url:
          '/pages/hospital_sub1/OutpatientRecordDetail/OutpatientRecordDetail?registerId=' +
          registerId,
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
    async onPay(record) {
      if (!record) {
        return;
      }

      const paymentFail = () => {
        uni.showToast({
          icon: 'none',
          title: '支付失败，请重试',
        });
      };

      let { deptName, doctorName, feeBillDate, registerId } = record;

      try {
        //#ifdef MP-ALIPAY
        if (this.aliNhsamp && parseFloat(record.totalAmt || '0') > 0) {
          // 支持医保支付
          await this.payment({
            params,
            nhsamp: true,
            mfrstre: false,
            prePayApiName: 'outpatientRecordPayment',
            prePayParams: {
              registerId,
              patientId: this.patient ? this.patient.id : null,
              feeBillDate,
              deptName,
              doctorName,
            },
          });
        }
        //#endif

        // 预支付
        const res = await this.$u.api.outpatientRecordPayment({
          registerId,
          patientId: this.patient ? this.patient.id : null,
          feeBillDate,
          deptName,
          doctorName,
        });
        if (!(res || {}).succeed) {
          throw new Error((res || {}).codeMsg);
        }

        let {
          wxPayMpOrderResult,
          alipayOrderResult,
          payRecord,
          appId,
          requirePayment = true,
        } = res.data;
        let params = {};

        // 免费
        if (!requirePayment || parseFloat(record.totalAmt || '0') <= 0) {
          // 强制刷新当前列表
          this.fetchData();

          // 直接跳转支付结果页
          uni.redirectTo({
            url: '/pages/hospital_sub1/OutpatientRecord/OutpatientRecord',
          });
          return;
        }

        //#ifdef MP-WEIXIN || H5
        let { nonceStr, packageValue, paySign, timeStamp, signType } =
          wxPayMpOrderResult || {};
        //#endif

        //#ifdef MP-WEIXIN
        params = {
          nonceStr,
          paySign,
          signType,
          timeStamp,
          package: packageValue,
        };
        //#endif

        //#ifdef H5
        params = {
          appId,
          nonceStr,
          paySign,
          signType,
          timeStamp,
          package: packageValue,
        };
        //#endif

        //#ifdef MP-ALIPAY
        params = { orderInfo: (alipayOrderResult || {}).tradeNo || '' };
        //#endif

        try {
          // 支付
          await this.payment({ params });

          // 强制刷新当前列表
          this.fetchData();

          // 跳转到轮训界面
          let succeedPageUrl = encodeURI(
            '/pages/hospital_sub1/OutpatientRecord/OutpatientRecord',
          );
          uni.redirectTo({
            url:
              '/pages/hospital/paymentCheck/paymentCheck?payRecordId=' +
              payRecord.id +
              '&succeedPageUrl=' +
              succeedPageUrl,
          });
        } catch (error) {
          paymentFail(payRecord.id);
        }
      } catch (error) {
        uni.showModal({
          title: '提示',
          content: (error || {}).message || '遇到意外错误，请重试',
          confirmText: '确定',
          showCancel: false,
          success: () => {},
        });
      }
    },
    fetchData() {
      uni.showLoading({ title: '请稍后...' });

      if (this.currentTab === 'WAIT_PAYMENT') {
        this.$u.api
          .outpatientRecordList({
            patientId: this.patient ? this.patient.id : null,
			beginTime: this.dateFrom,
			endTime: this.dateThru
          })
          .then((res) => {
            uni.stopPullDownRefresh();
            if (res && res.succeed) {
              let { list, patient } = res.data;
              this.waitPaymentList = list || [];
              this.patient = patient;

              // 无就诊人提醒
              this.$warnPatient(this.patient);
            }
            if (!this.waitPaymentList || this.waitPaymentList.length == 0) {
              // uni.showToast({
              //   title: '查询成功, 无数据！',
              //   icon: 'none',
              // });
            }
          })
          .catch((e) => {
            uni.stopPullDownRefresh();
          })
          .finally(() => {
            uni.hideLoading();
          });
        return;
      }

      if (this.currentTab === 'PAYMENT') {
        this.$u.api
          .outpatientRecordPaymentList({
            patientId: this.patient ? this.patient.id : null,
            dateFrom: this.dateFrom,
            dateThru: this.dateThru,
            patientFrom: 1,
          })
          .then((res) => {
            uni.stopPullDownRefresh();
            if (res && res.succeed) {
              let { list, patient } = res.data;
              this.paymentList = list || [];
              this.patient = patient;
            }
          })
          .catch((e) => {
            uni.stopPullDownRefresh();
          })
          .finally(() => {
            uni.hideLoading();
          });
      }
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
  onLoad(options) {
    reportCmPV_YL({ title: '门诊缴费', options });
    monitor.api({ api: '门诊缴费', success: true, c1: 'taSR_YL', time: 200 });
  },
  onShow() {
    this.fetchData();
  },
};
</script>

<style lang="stylus">
.out-patient-page {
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

	.tab-container {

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
					padding: 20rpx 10rpx;
					.item-content-row {
						display: flex;
						color: #666;
						font-size: 25rpx;
						justify-content: space-between;
						.left {
							padding-left: 10rpx;

						}
						.right {


							padding-right: 10rpx;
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
}
</style>
