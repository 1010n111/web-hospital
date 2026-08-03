<!--
 * @ Author: StephenChen
 * @ Create Time: 2022-02-10 11:01:37
 * @ Modified by: StephenChen
 * @ Modified time: 2022-02-10 12:03:08
 * @ Description: 新冠病毒检测订单支付
 -->

<template>
  <view class="page-content">
    <view class="card card-service">
      <view class="card-service_title">{{ service.FName || '-' }}</view>
      <view class="card-service_detail">7天服务有效期</view>
    </view>
    <view class="card">
      <u-cell-item
        :title="service.FName || '-'"
        :label="'x1' + (service.FUnit || '')"
        :arrow="false"
        :border-bottom="false"
        hover-class="none"
        icon="fingerprint"
        icon-size="80"
        :icon-style="{ color: '#04BA9B' }"
      ></u-cell-item>
    </view>

    <!-- 支付 -->
    <view class="pay-view_warp">
      <view class="pay-view">
        <view class="pay-view_info">
          <view>
            <u-checkbox name="agreement" v-model="agreement" label-size="24">
              我已阅读并同意《会员注册及健康服务协议》
            </u-checkbox>
            <view class="total">
              合计：<span class="total-price">{{
                '￥' + (service.FPrice || 0.0).toFixed(2)
              }}</span>
            </view>
          </view>
        </view>
        <view class="pay-view_action">
          <u-button type="primary" shape="circle" @click="handlePay()">
            立即支付
          </u-button>
        </view>
      </view>
    </view>
  </view>
</template>

<script>
import { paymentMixin } from '../../../common/payment';

export default {
  mixins: [paymentMixin],
  data() {
    return {
      agreement: false,
      service: {
        // FCalcFlag: 2,
        // FFeeItemID: 'e251bb7e-de3b-42a1-be92-cfc5db116635',
        // FItemCheckTypeId: 0,
        // FItemClassTypeId: 11,
        // FItemId: 'be4120c5-cf53-44cc-bf04-2d3ff8c66915',
        // FItemSampleTubeType: 0,
        // FItemTypeID: '42b7e921-2a90-4351-8c8f-c2585e58edd1',
        // FName: '新型冠状病毒核酸检测（标本混采）',
        // FNumber: '00004802',
        // FPrice: 10,
        // FUnit: '次',
        // FValid: false,
      },
    };
  },
  onLoad(option) {
    const params = (option.params || '{}').replace(/（卡点）/g, '');
    this.service = JSON.parse(params || '{}');
  },
  methods: {
    async handlePay() {
      if (!this.agreement) {
        this.showToast('请先阅读并同意服务协议');
        return;
      }

      try {
        const prePayRes = await this.onPay();

        let orderId = ((prePayRes || {}).payRecord || {}).orderId;
        if (!orderId)
          orderId = (((prePayRes || {}).data || {}).payRecord || {}).orderId;
        let payRecordId = ((prePayRes || {}).payRecord || {}).id;
        if (!payRecordId)
          orderId = (((prePayRes || {}).data || {}).payRecord || {}).id;

        // 跳转到轮训界面
        let succeedPageUrl = encodeURI(
          '/pages/hospital_sub1/covid19Check/payResult?orderId=' + orderId,
        );
        uni.redirectTo({
          url:
            '/pages/hospital/paymentCheck/paymentCheck?payRecordId=' +
            payRecordId +
            '&succeedPageUrl=' +
            succeedPageUrl,
        });
      } catch (error) {
        uni.showModal({
          title: '提示',
          content: (error || {}).message || '出现未知错误，请稍后再试！',
          showCancel: false,
          success: () => this.fetchData(),
        });
      }
    },

    onPay() {
      return new Promise(async (resolve, reject) => {
        try {
          // 预支付
          const prePayRes = await this.$u.api.covid19OrderPay(this.service);
          if (!prePayRes || !prePayRes.succeed) {
            return reject('支付失败');
          }

          let {
            wxPayMpOrderResult,
            alipayOrderResult,
            requirePayment = true,
          } = prePayRes.data || {};
          let params = {};

          // 0 元订单直接支付成功
          if (!requirePayment || this.service.FPrice === 0) {
            console.log('【支付成功】0元订单');
            return resolve(prePayRes);
          }

          //#ifdef MP-WEIXIN
          params = {
            ...wxPayMpOrderResult,
            provider: 'wxpay',
            package: wxPayMpOrderResult.packageValue,
          };
          //#endif

          //#ifdef H5
          params = {
            ...wxPayMpOrderResult,
            package: wxPayMpOrderResult.packageValue,
          };
          //#endif

          //#ifdef MP-ALIPAY
          params = {
            provider: 'alipay',
            orderInfo: (alipayOrderResult || {}).tradeNo,
          };
          //#endif

          try {
            // 支付
            await this.payment({ params });
            resolve(prePayRes);
          } catch (error) {
            reject('支付失败');
          }
        } catch (error) {
          console.log('【支付失败】', error);
          reject(error);
        }
      });
    },

    showToast(message) {
      if (!message) return;
      uni.showToast({
        icon: 'none',
        title: message,
      });
    },
  },
};
</script>

<style lang="stylus" scoped>
.page-content {
  min-height: 100%;
  padding 30rpx;
  // background: #ecf5ff;
}
.card {
  background: #fff;
  border-radius: 10rpx;
	padding: 30rpx;
	margin-bottom: 30rpx;
}
.card-service {
	background: #40a9ff;
	color #fff;
}
.card-service_title {
	font-size: 1.3em;
	font-weight: bold;
	margin-bottom: 20rpx;
}

.pay-view_warp {
	position: absolute;
	left: 0;
	right: 0;
	bottom: 0;
}

.pay-view {
	background: #fff;
	display: flex;
	flex-direction: row;
	justify-content: space-between;
	align-items: center;
	padding: 30rpx;
}

.total {
	margin-top: 8rpx;
}
.total-price {
	font-size: 1.5em;
	font-weight: bold;
	color: red;
}
</style>
