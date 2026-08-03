<template>
  <view class="register-record-page">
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

    <view v-if="!list || list.length === 0" style="padding: 180rpx">
      <u-empty text="抱歉，暂无挂号数据" mode="list"></u-empty>
    </view>

    <view class="list-wrapper" v-if="list && list.length > 0">
      <view class="item-wrapper" v-for="row in list" :key="row.hisRegRecordId">
        <template v-if="row.hisRecord">
          <view class="name">{{ row.doctorName }}</view>
          <view class="name">{{ row.deptName }}</view>
          <view class="mobile"
            >挂号费：<view class="amount">￥{{ row.price }}</view></view
          >
          <view class="mobile">就诊人：{{ $handleName(row.patientName) }}</view>
          <view class="mobile">就诊时间：{{ showItemVisitDate(row) }}</view>
          <view class="mobile">挂号时间：{{ showItemRegTime(row) }}</view>
		  <view class="mobile">门诊号：{{ showItemHisNo(row.patientMZNo) }}</view>
		  <view class="mobile">挂号类别：{{ showItemType(row.source) }}</view>

          <view class="status-label red">{{
            statusMap[row.status + ''] ? statusMap[row.status + ''] : '-'
          }}</view>
        </template>
        <template v-else>
          <view class="name">{{ row.registerRecord.doctorName }}</view>
          <view class="name">{{ row.registerRecord.deptName }}</view>
          <view class="mobile"
            >挂号费：<view class="amount"
              >￥{{ row.registerRecord.regFee }}</view
            ></view
          >
          <view class="mobile"
            >就诊人：{{ $handleName(row.registerRecord.patientName) }}</view
          >
          <view class="mobile"
            >手机号码：{{
              $handleMobile(row.registerRecord.patientMobile)
            }}</view
          >
          <view class="mobile"
            >就诊时间：{{ row.registerRecord.visitDate }}
            {{ row.registerRecord.beginTime }}~{{
              row.registerRecord.endTime
            }}</view
          >

          <view class="status-label red">{{
            statusMap2[row.registerRecord.status + '']
              ? statusMap2[row.registerRecord.status + '']
              : '-'
          }}</view>
        </template>

        <view class="fun-btn-wrapper">
          <view
            @click="repay(row.registerRecord.id, row.registerRecord.regFee)"
            class="fun-btn"
            v-if="row.allowRepay"
            >立即支付</view
          >
          <view
            @click="cancelRegisterRecord(row.registerRecord.id)"
            class="fun-btn gary"
            v-if="row.allowRefund"
          >
            取消挂号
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

    <mfrstre ref="mfrstre" />
  </view>
</template>

<script>
import { paymentMixin } from '../../../common/payment';
import mfrstre from '../../../components/mfrstre/mfrstre.vue';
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
  components: { mfrstre },
  mixins: [paymentMixin],
  data() {
    return {
      pageInit: false,
      list: [],
      statusMap: {
        1: '待就诊',
        2: '已就诊',
        3: '已退号',
      },
      statusMap2: {
        0: '未支付',
        1: '已支付',
        2: '已就诊',
        3: '已取消',
        4: '已过期',
      },
      patientListShow: false,
      patientList: [],
      patient: null,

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
  methods: {
    dateFromConfirm(date) {
      let { year, month, day } = date;
      this.dateFrom = `${year}-${month}-${day}`;
    },
    dateThruConfirm(date) {
      let { year, month, day } = date;
      this.dateThru = `${year}-${month}-${day}`;
    },
    async repay(registerRecordId, regFee) {
      try {
        // 蚂蚁森林授权
        await this.$refs.mfrstre.mfrstreAuth();

        //#ifdef MP-ALIPAY
        if (this.aliNhsamp && parseFloat(regFee || '0') > 0) {
          // 支持医保支付
          await this.payment({
            params,
            nhsamp: true,
            mfrstre: true,
            prePayApiName: 'registerRecordRepay',
            prePayParams: { registerRecordId },
          });
        }
        //#endif

        // 预支付
        const res = await this.$u.api.registerRecordRepay({ registerRecordId });
        if (!(res || {}).succeed) {
          throw new Error((res || {}).codeMsg);
        }

        let {
          payRecord,
          appId,
          wxPayMpOrderResult,
          alipayOrderResult,
          requirePayment = true,
        } = res.data;
        let params = {};

        // 免费号
        if (!requirePayment || parseFloat(regFee || '0') <= 0) {
          // 收集森林能量
          await this.$refs.mfrstre.collect('1', registerRecordId);

          // 直接跳转挂号详情
          uni.redirectTo({
            url:
              '/pages/hospital/registerRecordDetail/registerRecordDetail?id=' +
              registerRecordId,
          });
          return;
        }

        //#ifdef MP-WEIXIN || H5
        const { nonceStr, packageValue, paySign, timeStamp, signType } =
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

          // 收集森林能量
          await this.$refs.mfrstre.collect('1', registerRecordId);

          // 跳转到轮训界面
          let succeedPageUrl = encodeURI(
            '/pages/hospital/registerRecordDetail/registerRecordDetail?id=' +
              registerRecordId,
          );
          uni.redirectTo({
            url:
              '/pages/hospital/paymentCheck/paymentCheck?payRecordId=' +
              payRecord.id +
              '&succeedPageUrl=' +
              succeedPageUrl,
          });
        } catch (error) {
          uni.showToast({
            icon: 'none',
            title: '支付失败，请重试',
          });
        }
      } catch (error) {
        uni.showModal({
          title: '提示',
          content: (error || {}).message || '出现未知错误，请稍后再试！',
          showCancel: false,
          success: () => this.fetchData(),
        });
      }
    },
    cancelRegisterRecord(registerRecordId) {
      uni.showModal({
        title: '提示',
        content: '确认取消挂号吗？',
        confirmText: '确认',
        success: (r) => {
          if (r.confirm) {
            this.$u.api
              .registerRecordRefund({
                registerRecordId,
              })
              .then((res) => {
                if (res && res.succeed) {
                  uni.showModal({
                    title: '提示',
                    content: '挂号取消成功',
                    showCancel: false,
                    success: () => {
                      this.fetchData(1);
                    },
                  });
                } else {
                  let { codeMsg } = res || {};
                  uni.showModal({
                    title: '提示',
                    content: codeMsg || '出现未知错误，请稍后再试！',
                    showCancel: false,
                    success: () => {
                      this.fetchData(1);
                    },
                  });
                }
              });
          }
        },
      });
    },
    fetchData() {
      this.$u.api
        .registerRecordList({
          patientId: this.patient ? this.patient.id : null,
          dateFrom: this.dateFrom,
          dateThru: this.dateThru,
          patientFrom: 1,
        })
        .then((res) => {
          uni.stopPullDownRefresh();

          if (res && res.succeed) {
            let { list = [], patient = null } = res.data || {};

            this.list = list;
            this.patient = patient;

            // 无就诊人提醒
            this.$warnPatient(this.patient);

            this.pageInit = true;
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
	//控制是否展示门诊号
	showItemHisNo(patientMZNo){
		if(patientMZNo == null){
			return ""
		}else{
			return patientMZNo
		}
	},
	//判断是否从His同步的挂号
	showItemType(source){
		if(source == "2"){
			return "线上挂号"
		}else{
			return "线下挂号"
		}
	},
	//格式化his过来的就诊时间
	showItemVisitDate(row){
		if(row.hisRecord){
			//格式化时间
			return dayjs(row.visitDate).format('YYYY-MM-DD HH:mm:ss')
		}
	},
	showItemRegTime(row){
		if(row.hisRecord){
			//格式化时间
			return dayjs(row.regTime).format('YYYY-MM-DD')
		}
	}
  },
  onPullDownRefresh() {
    this.fetchData();
  },
  onLoad(options) {
    reportCmPV_YL({ title: '挂号记录查询', options });
    monitor.api({
      api: '挂号记录查询',
      success: true,
      c1: 'taSR_YL',
      time: 200,
    });
  },
  onShow() {
    this.fetchData();
  },
};
</script>

<style lang="stylus">
.register-record-page {
	min-height: 100vh;
	background-color: #fafafa;
	.fun-btn-wrapper {
		overflow: hidden;
		.fun-btn {
			margin-top: 32rpx;
			float: right;
			margin-left 32rpx;
			display: inline-block;
			padding: 16rpx 32rpx;
			background-color: #3b71e8;
			border-radius: 8rpx;
			color: #fff;
			&.gary {
				background-color: #aaa;
			}
		}
	}
	.list-wrapper {
		width calc(100% - 32rpx)
		margin-left 16rpx
		padding 16rpx
		border solid 1rpx #ddd
		border-radius 16rpx
		overflow hidden
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		.item-wrapper {
			padding 32rpx 16rpx
			background-color #fff
			position relative
			&:not(:last-child) {
				border-bottom dashed 2rpx #ddd
			}
			.status-label {
				font-size: 14PX;
				position: absolute;
				top: 32rpx;
				right: 16rpx;
				&.red {
					color: red;
				}
				&.green {
					color: green;
				}
				&.gary {
					color: gary;
				}
			}
			.amount {
				font-size: 14PX;
				color: red;
				display: inline-block;
			}
			.name {
				font-size 14PX
				margin-bottom 16rpx
			}
			.mobile {
				font-size 14PX
				color #666
				margin-bottom 8rpx
			}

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
	.query-btn-wrapper {
		background-color: #3b71e8;
		padding: 0 32rpx 32rpx 32rpx;
		overflow: hidden;
		.query-btn {
			background-color: #fff;
			color: #3b71e8;
			padding: 10rpx 20rpx;
			float: right;
			border-radius: 4rpx;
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
