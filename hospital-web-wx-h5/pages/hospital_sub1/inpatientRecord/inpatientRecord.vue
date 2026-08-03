<template>
  <view class="inpatient-page">
    <view class="patient-wrapper">
      <view class="patient-info" v-if="patient"
        >{{ $handleName(patient.name) }}（{{
          $handleMobile(patient.mobile)
        }}）</view
      >
      <view class="patient-info" v-else>请选择就诊人</view>
      <view class="patient-switch-btn" @click="showPatientListSelect()"
        >更换就诊人</view
      >
    </view>

    <view class="container">
      <view class="title">住院信息</view>
      <view class="detail">
        <view class="detail-wrapper" v-if="detail">
          <view class="more-line">
            <view class="label">住院号</view>
            <view class="des">{{ detail.admissionNum }}</view>
          </view>
          <view class="more-line">
            <view class="label">床位号</view>
            <view class="des">{{ detail.bedNo }}</view>
          </view>
          <view class="more-line">
            <view class="label">住院科室</view>
            <view class="des">{{ detail.deptName }}</view>
          </view>
          <view class="more-line">
            <view class="label">入院时间</view>
            <view class="des">{{ detail.inDate }}</view>
          </view>
          <view class="more-line">
            <view class="label">押金余额</view>
            <view class="des">￥{{ detail.balance }}</view>
          </view>
          <view class="more-line">
            <view class="label">总费用</view>
            <view class="des">￥{{ detail.totalFee }}</view>
          </view>
        </view>
        <view class="detail-empey" v-else style="padding: 80rpx">
          <u-empty text="无住院信息" mode="list"></u-empty>
        </view>
      </view>
    </view>

    <view class="container" style="margin-top: 32rpx">
      <view class="title">缴费</view>
      <view class="detail">
        <view
          @click="changePaymentAmount(amount)"
          :class="[
            'amount-item',
            paymentAmountSelectedType === amount.type ? 'active' : null,
          ]"
          v-for="(amount, index) in paymentAmountList"
          :key="index"
        >
          {{ amount.label }}
        </view>

        <view
          class="custom-amount"
          v-if="paymentAmountSelectedType === 'CUSTOM'"
        >
          <u-input
            v-model="paymentCustomAmount"
            type="number"
            placeholder="请输入自定义金额(最少500)"
            :border="true"
          />
        </view>

        <view class="subamount-btn">
          <u-button
            :class="[detail ? null : 'disabled']"
            type="primary"
            @click="paymentAmountSubmit"
          >
            确认缴费
          </u-button>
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
export default {
  mixins: [paymentMixin],
  data() {
    return {
      detail: null,
      paymentAmountList: [
        { type: 'FIXED_0', amount: 500, label: '￥500.00' },
        { type: 'FIXED_1', amount: 1000, label: '￥1000.00' },
        { type: 'FIXED_2', amount: 3000, label: '￥3000.00' },
        { type: 'FIXED_3', amount: 5000, label: '￥5000.00' },
        { type: 'FIXED_4', amount: 8000, label: '￥8000.00' },
        { type: 'CUSTOM', amount: null, label: '自定义金额' },
      ],
      paymentAmountSelectedType: 'FIXED_0',
      paymentCustomAmount: 500,

      pageInit: false,
      patientListShow: false,
      patientList: [],

      list: [],
      patient: null,

      currentZyRegisterId: null,
      currentAdmissionNum: null,
    };
  },
  onLoad(options) {
    reportCmPV_YL({ title: '住院缴费', options });
  },
  methods: {
    async paymentAmountSubmit() {
      if (!this.detail) {
        return;
      }
      let paymentCustomAmount = parseFloat(this.paymentCustomAmount);
      if (isNaN(paymentCustomAmount) || paymentCustomAmount < 500) {
        uni.showModal({
          title: '提示',
          content: '请输入正确的金额（最少500）',
          showCancel: false,
          success() {},
        });
        return;
      }

      if (!this.patient) {
        uni.showModal({
          title: '提示',
          content: '请选择就诊人',
          showCancel: false,
          success() {},
        });
        return;
      }

      if (!this.currentZyRegisterId || !this.currentAdmissionNum) {
        uni.showModal({
          title: '提示',
          content: '请选择交款的住院记录',
          showCancel: false,
          success() {},
        });
      }

      const paymentCancel = (payRecordId) => {
        this.$u.api.payRecordPaymentCancel({ payRecordId }).then((res) => {
          if (res && res.succeed) {
            console.log('取消支付接口调用成功');
          }
        });
      };

      try {
        // 预支付
        const res = await this.$u.api.inpatientRecordPayment({
          amount: paymentCustomAmount,
          patientId: this.patient.id,
          zyRegisterId: this.currentZyRegisterId,
          admissionNum: this.currentAdmissionNum,
        });
        if (!(res || {}).succeed) throw new Error();

        let {
          payRecord,
          wxPayMpOrderResult,
          alipayOrderResult,
          appId,
          requirePayment = true,
        } = res.data;
        let params = {};

        // 免费
        if (!requirePayment) {
          // 直接跳转支付结果页
          uni.redirectTo({
            url: '/pages/hospital_sub1/commonPaymentSuccess/commonPaymentSuccess',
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

          // 跳转到轮训界面
          let succeedPageUrl = encodeURI(
            '/pages/hospital_sub1/commonPaymentSuccess/commonPaymentSuccess',
          );
          uni.redirectTo({
            url:
              '/pages/hospital/paymentCheck/paymentCheck?payRecordId=' +
              payRecord.id +
              '&succeedPageUrl=' +
              succeedPageUrl,
          });
        } catch (error) {
          // 取消支付
          paymentCancel(payRecord.id);
        }
      } catch (error) {
        uni.showModal({
          title: '提示',
          content: (error || {}).message || '出现未知错误，请重试',
          showCancel: false,
          success: () => (this.paymentShow = false),
        });
      }
    },
    changePaymentAmount(paymentAmount) {
      let { type, amount } = paymentAmount;
      this.paymentCustomAmount = amount;
      this.paymentAmountSelectedType = type;
    },
    fetchData() {
      this.$u.api
        .inpatientRecordDetail({
          patientId: this.patient ? this.patient.id : null,
        })
        .then((res) => {
          uni.stopPullDownRefresh();

          if (res && res.succeed) {
            let { data, patient } = res.data || {};

            this.pageInit = true;

            this.detail = data;
            this.patient = patient;

            // 无就诊人提醒
            this.$warnPatient(this.patient);

            if (this.detail) {
              this.currentZyRegisterId = this.detail.zyRegisterId;
              this.currentAdmissionNum = this.detail.admissionNum;
            }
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
  onPullDownRefresh() {
    this.fetchData();
  },
  onShow() {
    this.fetchData();
  },
};
</script>

<style lang="stylus">
.inpatient-page {
	background-color: #fafafa;
	min-height: 100vh;
	.disabled {
		background-color #ddd !important
	}
	.container {
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.1)
		.title {
			border-bottom solid 1rpx #ddd
			padding 28rpx
			background-color #fff
		}
		.detail {
			background-color #fff
			overflow hidden
			.amount-item {
				width 33.3%
				float left
				text-align center
				padding 54rpx 0
				position relative
				border-right solid 1rpx #ddd
				border-bottom solid 1rpx #ddd
				&.active {
					background-color #3b71e8
					color #fff
				}
			}
			.custom-amount {
				width 100%
				float left
				padding 32rpx 32rpx 0 32rpx
			}
			.subamount-btn {
				width 100%
				float left
				padding 32rpx
			}
			.detail-wrapper {
				padding: 32rpx;
				overflow: hidden;
				.more-line {
					width: 50%;
					float: left;
					&:not(:last-child) {
						margin-bottom 32rpx
					}
					.label {
						font-size 14PX
						color #666666
					}
					.des {
						font-size 14PX
						margin-top 8rpx
						padding-right 16rpx
					}
				}
			}
		}
	}
	.popup-content {
		padding: 32rpx;
		.custom-wrapper {
			padding: 32rpx 0;
		}
		.sub-btn {
			margin: 64rpx 0;
		}
	}
	.query-btn-wrapper {
		padding: 0 32rpx 32rpx 32rpx;
		overflow: hidden;
		.query-btn {
			background-color: #3b71e8;
			color: #fff;
			padding: 16rpx 40rpx;
			float: right;
			border-radius: 4rpx;
		}
	}

	.patient-wrapper {
		background-color: #3b71e8;
		color: #fff;
		padding: 20rpx 32rpx;
		font-size: 14PX;
		overflow: hidden;
		.patient-switch-btn {
			background-color: #fff;
			color: #3b71e8;
			padding: 10rpx 20rpx;
			float: right;
			border-radius: 4rpx;
		}
		.patient-info {
			width: 60%;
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

}
</style>
