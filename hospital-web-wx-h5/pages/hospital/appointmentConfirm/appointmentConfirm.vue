<template>
  <view class="appointment-confirm-page">
    <template v-if="pageInit">
      <view class="top-wrapper">
        <view class="detail-wrapper">
          <view
            class="avator"
            :style="{ backgroundImage: 'url(' + doctor.imageUrl + ')' }"
          ></view>
          <view class="info-wrapper">
            <view class="name"
              >{{ doctor.doctorName || '' }}（{{
                doctor.professionalTitle || ''
              }}）</view
            >
            <view class="tags">科室：{{ scheduleInfo.deptName || '' }}</view>
          </view>
        </view>
        <view class="info-row">
          <view class="info-label">挂号科室：</view>
          <view class="info-value">{{ scheduleInfo.deptName }}</view>
        </view>
        <view class="info-row">
          <view class="info-label">就诊时间：</view>
          <view class="info-value">{{ scheduleDetail.beginTime }}</view>
        </view>
        <view class="info-row">
          <view class="info-label">挂号费用：</view>
          <view class="info-value red">￥{{ scheduleInfo.regFee || '0' }}</view>
        </view>
      </view>

      <view class="fun-wrapper">
        <view class="fun-item" @click="showPatientListSelect()">
          <view class="fun-left">
            {{ patient ? $handleName(patient.name) : '选择就诊人' }}
          </view>
          <view class="fun-middle">点击选择就诊人</view>
          <view class="fun-right">
            <u-icon name="arrow-right" size="28" color="#666666"></u-icon>
          </view>
        </view>
      </view>

      <mfrstre ref="mfrstre" :showBar="true" />

      <view class="sub-btn">
        <u-button type="primary" @click="submit">立即预约挂号</u-button>
      </view>
    </template>

    <view class="init-wrapper" v-if="!pageInit">页面数据加载中...</view>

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
import mfrstre from '../../../components/mfrstre/mfrstre.vue';
import { reportCmPV_YL } from '../../../utils/cloudMonitorHelper';
export default {
  components: { mfrstre },
  mixins: [paymentMixin],
  data() {
    return {
      pageInit: false,
      scheduleDetailId: null,
      patientId: null,
      patient: null,
      doctor: null,
      scheduleInfo: null,
      scheduleDetail: null,

      patientListShow: false,
      patientList: [],
    };
  },
  methods: {
    async submit() {
      if (!this.patientId) {
        uni.showModal({
          title: '提示',
          content: '请选择就诊人',
          confirmText: '前往选择就诊人',
          showCancel: false,
          success: () => {
            this.showPatientListSelect();
          },
        });
        return;
      }
      const paymentCancel = (payRecordId) => {
        this.$u.api.payRecordPaymentCancel({ payRecordId }).then((res) => {
          if (res && res.succeed) {
            console.log('取消支付接口调用成功');
          }
        });
      };

      try {
        // 蚂蚁森林授权
        await this.$refs.mfrstre.mfrstreAuth();

        //#ifdef MP-ALIPAY
        if (
          this.aliNhsamp &&
          parseFloat((this.scheduleInfo || {}).regFee || '0') > 0
        ) {
          // 支持医保支付
          await this.payment({
            params,
            nhsamp: true,
            mfrstre: true,
            prePayApiName: 'registerRecordCreate',
            prePayParams: {
              scheduleDetailId: this.scheduleDetailId,
              patientId: this.patientId,
            },
          });
        }
        //#endif

        // 预支付
        const res = await this.$u.api.registerRecordCreate({
          scheduleDetailId: this.scheduleDetailId,
          patientId: this.patientId,
        });
        if (!(res || {}).succeed) {
          throw new Error((res || {}).codeMsg);
        }

        let {
          payRecord,
          wxPayMpOrderResult,
          alipayOrderResult,
          registerRecord,
          requirePayment = true,
          appId,
        } = res.data;
        let params = {};

        // 免费号
        if (!requirePayment) {
          // 收集森林能量
          await this.$refs.mfrstre.collect('1', registerRecord.id);

          // 直接跳转挂号详情
          uni.redirectTo({
            url:
              '/pages/hospital/registerRecordDetail/registerRecordDetail?id=' +
              registerRecord.id,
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
          package: packageValue,
          paySign,
          timeStamp,
          signType,
        };
        //#endif

        //#ifdef H5
        params = {
          appId,
          timeStamp,
          nonceStr,
          package: packageValue,
          signType,
          paySign,
        };
        //#endif

        //#ifdef MP-ALIPAY
        params = {
          orderInfo: (alipayOrderResult || {}).tradeNo,
        };
        //#endif

        try {
          // 支付
          await this.payment({ params });

          // 收集森林能量
          await this.$refs.mfrstre.collect('1', registerRecord.id);

          // 跳转到轮训界面
          let succeedPageUrl = encodeURI(
            '/pages/hospital/registerRecordDetail/registerRecordDetail?id=' +
              registerRecord.id,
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
          // paymentCancel(payRecord.id);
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
    showPatientListSelect() {
      this.fetchPatientList();
      this.patientListShow = true;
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
      this.patientId = patient.id;
      this.patient = patient;
    },
    fetchPatientList() {
      this.$u.api.patientListAll({}).then((res) => {
        if (res && res.succeed) {
          this.patientList = res.data || [];
        }
      });
    },
    fetchData() {
      if (!this.scheduleDetailId) {
        return;
      }
      this.$u.api
        .registerRecordPre({
          scheduleDetailId: this.scheduleDetailId,
          patientId: this.patientId,
        })
        .then((res) => {
          if (res && res.succeed) {
            let { patient, scheduleInfo, scheduleDetail, doctor } =
              res.data || {};

            this.patient = patient;
            if (patient) {
              this.patientId = this.patient.id;
            }
            this.scheduleInfo = scheduleInfo;
            this.scheduleDetail = scheduleDetail;
            this.doctor = doctor;

            this.pageInit = true;
          }
        });
    },
  },
  onLoad(options) {
    reportCmPV_YL({ title: '预约挂号', options });
    reportCmPV_YL({ title: '挂号缴费', options });

    let { scheduleDetailId } = options || {};
    this.scheduleDetailId = scheduleDetailId;
  },
  onReady() {
    if (!this.pageInit) {
      this.fetchData();
    }
  },
};
</script>

<style lang="stylus">
.appointment-confirm-page {
	height 100%
	min-height 100%
	background-color #f6f6f6
	.init-wrapper {
		height: 750rpx;
		line-height: 750rpx;
		text-align: center;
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
	.sub-btn {
		margin-top 64rpx
		padding 0 32rpx
	}
	.fun-wrapper {
		background-color #ffffff
		margin-top 32rpx
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		.fun-item {
			display flex
			height 100rpx
			align-items center
			.fun-left {
				width 200rpx
				padding-left 32rpx
				box-sizing border-box
				overflow hidden
				white-space nowrap
			}
			.fun-middle {
				flex 1
				text-align right
				overflow hidden
				text-overflow ellipsis
				white-space nowrap
			}
			.fun-right {
				text-align center
				width 80rpx
			}
		}
	}
	.info-row {
		padding 0 32rpx
		display flex
		font-size 14PX
		margin-bottom 20rpx
		.info-label {
			color: #666
		}
		.info-value {
			&.red {
				color: red;
			}
		}
		&:last-child{
			padding-bottom 32rpx
		}
	}
	.confirm-wrapper {
		padding 32rpx
	}
	.confirm-title {
		padding 32rpx
	}
	.confirm-info-wrapper {
		margin-bottom 32rpx
		.label {
			color #666
			font-size 12PX
			font-weight bold
			margin-bottom 8rpx
		}
	}
	.top-wrapper {
		background-color #fff
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
	}
	.detail-wrapper {
		padding 32rpx
		display flex
		justify-content center
		align-items center
		.avator {
			width 100rpx
			height 100rpx
			border-radius 50%
			overflow hidden
			background-size cover
			background-repeat no-repeat
			box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		}
		.info-wrapper {
			flex 1
			padding-left 32rpx
			.name {
				font-size 14PX
			}
			.tags {
				font-size 14PX
				margin-top 8rpx
				color #666
			}
		}
	}
}
</style>
