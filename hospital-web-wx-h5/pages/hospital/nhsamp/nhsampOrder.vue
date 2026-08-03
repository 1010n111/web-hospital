<!--
 * @ Author: StephenChen
 * @ Create Time: 2022-12-25 21:14:41
 * @ Modified by: StephenChen
 * @ Modified time: 2022-12-26 11:54:38
 * @ Description: 支付宝医保卡支付订单确认页面
 -->

<template>
  <div>
    <div class="order-header">
      <div class="order-header__info">
        <div class="info">付款给</div>
        <div class="hospital">
          {{ hospitalName || '医院' }}
        </div>
      </div>
      <div class="order-header__cover">
        <u-image
          width="60px"
          mode="widthFix"
          src="/static/imgs/nhsamp_hospital.png"
        />
      </div>
    </div>
    <div class="order-content__warp">
      <!-- 费用总额 -->
      <div class="order-content">
        <div class="content-title u-border-bottom">
          <u-cell-item
            title="费用总额"
            hover-class="none"
            :value="`${(feeSumamt || 0).toFixed(2)}元`"
            :arrow="false"
            :border-top="false"
            :border-bottom="false"
            :border-gap="false"
            :title-style="{
              fontSize: '40rpx',
              fontWeight: 'bold',
              color: '#606266',
            }"
            :value-style="{
              fontSize: '40rpx',
              fontWeight: 'bold',
              color: '#606266',
            }"
          />
        </div>
        <div class="content-list">
          <div
            class="content-list__item"
            :class="{ 'last-item': index == items.length - 1 }"
            v-for="(item, index) in items"
            :key="index"
          >
            <div class="content-list__item__title">{{ item.title }}</div>
            <div class="content-list__item__value">{{ item.value }}</div>
          </div>
          <!-- <u-cell-item
            v-for="(item, index) in items"
            class="content-list__item"
            hover-class="none"
            :key="index"
            :title="item.title"
            :value="item.value"
            :arrow="false"
            :border-top="false"
            :border-bottom="false"
            :border-gap="false"
            :title-style="{
              color: index === items.length - 1 ? '#3b71e8' : '#909399',
              fontWeight: index === items.length - 1 ? 'bold' : 'normal',
              fontSize: index === items.length - 1 ? '36rpx' : '32rpx',
            }"
            :value-style="{
              color: index === items.length - 1 ? '#3b71e8' : '#909399',
              fontWeight: index === items.length - 1 ? 'bold' : 'normal',
              fontSize: index === items.length - 1 ? '36rpx' : '32rpx',
            }"
          /> -->
        </div>
        <div
          v-if="showDetailBtn"
          class="order-detail u-border-top"
          @click="onShowDetail"
        >
          查看明细
        </div>
      </div>

      <!-- 账户选择 -->
      <!-- <div class="use-account">
        <div class="use-account__header">个人账户支付</div>
        <div class="use-account__selecter">
          <div class="radio-button">
            <u-button
              @click="accountType = '1'"
              :type="accountType === '1' ? 'primary' : ''"
              plain
              >使用</u-button
            >
          </div>
          <div class="radio-button">
            <u-button
              @click="accountType = '2'"
              :type="accountType === '2' ? 'primary' : ''"
              plain
              >不使用</u-button
            >
          </div>
        </div>
      </div> -->

      <div class="order-footer__slogan">
        <u-image
          width="40px"
          mode="widthFix"
          src="/static/imgs/nhsamp_icon.png"
        />
        <div class="slogan-title">医保移动支付</div>
      </div>
    </div>

    <div class="order-footer">
      <div class="order-footer__paybar">
        <div class="pay-total">
          您还需支付：<span class="pay-total__count">{{
            `¥${(ownPayAmt || 0).toFixed(2)}`
          }}</span>
        </div>
        <u-button
          type="primary"
          shape="circle"
          :loading="loading"
          @click="onPay"
          >去支付</u-button
        >
      </div>
    </div>

    <mfrstre ref="mfrstre" />
  </div>
</template>

<script>
import { paymentMixin } from '../../../common/payment';
import mfrstre from '../../../components/mfrstre/mfrstre.vue';

export default {
  components: { mfrstre },
  mixins: [paymentMixin],
  data() {
    return {
      loading: false,
      prePayApiName: null,
      prePayParams: null,
      nhsampResultCode: null, // SUCCESS-授权成功，CHANNEL_UNAUTH-渠道未授权，CANCEL_AUTH-用户取消授权
      mfrstre: false, // 是否需要收集蚂蚁森林能量
      accountType: '1', // 账户类型
      hospitalName: null,
      feeSumamt: 0, // 费用总额
      ownPayAmt: 0, // 待支付金额
      items: [
        { key: 'fundPay', title: '医保基金支付', value: '0.00元' },
        { key: 'psnAcctPay', title: '个人账户支付', value: '0.00元' },
        { key: 'other', title: '其他抵扣金额', value: '0.00元' },
        { key: 'ownPayAmt', title: '现金支付', value: '0.00元' },
      ],
      prePayInfo: {},
      registerId: '', // 查询详情需要
      registerRecordId: '', // 后续挂号查询需要
    };
  },
  computed: {
    showDetailBtn() {
      // 仅门诊缴费可查看详情
      return this.prePayApiName && this.prePayApiName.startsWith('outpatient');
    },
  },
  onLoad(options) {
    const { mfrstre, api, params, resultCode, medialAuthId } = options || {};
    this.mfrstre = JSON.parse(mfrstre || false);
    this.nhsampResultCode = resultCode;
    this.prePayApiName = api;
    this.prePayParams = JSON.parse(params || '{}') || {};
    this.registerId = this.prePayParams.registerId;
    this.prePayParams.isAliInsurancePay = 'SUCCESS' === this.nhsampResultCode; // 是否医保支付
    this.prePayParams.medialAuthId = medialAuthId;
  },
  onShow() {
    if (!Object.keys(this.prePayInfo || {}).length) {
      this.fetchData();
    }
  },
  methods: {
    async fetchData() {
      try {
        this.loading = true;
        if (!this.prePayApiName || !this.prePayApiName.length) {
          throw new Error('获取订单失败，请重试');
        }

        uni.showLoading({ title: '请稍后...' });

        const res = await this.$u.api[this.prePayApiName](this.prePayParams);
        if (!(res || {}).succeed) {
          throw new Error((res || {}).codeMsg || '获取订单失败，请重试');
        }
        this.prePayInfo = (res || {}).data || {};

        // registerId
        if (!this.registerId || !this.registerId.length) {
          if (this.prePayInfo && this.prePayInfo.payRecord) {
            this.registerId = this.prePayInfo.payRecord.id;
          }
        }
        if (!this.registerId || !this.registerId.length) {
          if (this.prePayInfo && this.prePayInfo.registerRecord) {
            this.registerId = this.prePayInfo.registerRecord.id;
          }
        }

        // 设置订单信息
        const { alipayOrderResult = {}, payRecord = {} } = this.prePayInfo;
        this.hospitalName = alipayOrderResult.hospitalName;
        if ('SUCCESS' === this.nhsampResultCode) {
          // 医保支付
          const order = alipayOrderResult.commerceMedicalResult || {};
          this.feeSumamt = order.feeSumamt;
          this.ownPayAmt = order.ownPayAmt;
          this.items.map(
            (i) => (i.value = (order[i.key] || 0).toFixed(2) + '元'),
          );
          this.items = [...this.items];
        } else {
          // 非医保支付
          this.feeSumamt = payRecord.payAmount;
          this.ownPayAmt = payRecord.payAmount;
          this.items = [
            {
              key: 'ownPayAmt',
              title: '现金支付',
              value: (payRecord.payAmount || 0).toFixed(2) + '元',
            },
          ];
        }

        this.loading = false;
      } catch (error) {
        uni.showModal({
          title: '提示',
          content: (error || {}).message || '遇到意外错误，请重试',
          confirmText: '重试',
          success: (res) => {
            if (res.confirm) {
              this.fetchData();
            } else {
              uni.reLaunch({ url: '/pages/hospital/home/home' });
            }
          },
        });
      } finally {
        uni.hideLoading();
      }
    },
    onShowDetail() {
      uni.navigateTo({
        url:
          '/pages/hospital/nhsamp/nhsampOrderDetail?registerId=' +
          this.registerId,
      });
    },
    async onPay() {
      //#ifdef MP-ALIPAY
      try {
        if (this.mfrstre) {
          // 蚂蚁森林授权
          await this.$refs.mfrstre.mfrstreAuth();
        }

        // 支付参数
        const { registerRecord, alipayOrderResult, payRecord } =
          this.prePayInfo;

        if ('SUCCESS' === this.nhsampResultCode) {
          // 医保支付
          const payParams = {
            orderStr:
              ((alipayOrderResult || {}).commerceMedicalResult || {})
                .orderStr || '',
          };
          await this.alipayNhsampPayment({ params: payParams });
        } else {
          // 自费支付
          const payParams = {
            orderInfo: (alipayOrderResult || {}).tradeNo || '',
          };
          await this.payment({ params: payParams });
        }

        this.registerRecordId =
          this.prePayParams.registerRecordId || (registerRecord || {}).id;

        if (this.mfrstre) {
          // 收集森林能量
          await this.$refs.mfrstre.collect('1', this.registerRecordId);
        }

        // 跳转到支付结果查
        let succeedPageUrl = encodeURIComponent(
          `/pages/hospital/nhsamp/nhsampResult?api=${
            this.prePayApiName
          }&params=${JSON.stringify(this.prePayParams)}&resultCode=${
            this.nhsampResultCode
          }&registerId=${this.registerId}&registerRecordId=${
            this.registerRecordId
          }`,
        );
        uni.redirectTo({
          url:
            '/pages/hospital/paymentCheck/paymentCheck?payRecordId=' +
            payRecord.id +
            '&succeedPageUrl=' +
            succeedPageUrl,
        });
      } catch (error) {
        uni.showModal({
          title: '提示',
          content: (error || {}).message || '遇到意外错误，请重试',
          confirmText: '确定',
          showCancel: false,
          success: () => {},
        });
      }
      //#endif
    },
  },
};
</script>

<style lang="scss" scoped>
.order-header {
  background: #3b71e8;
  color: white;
  padding: 30rpx;
  border-bottom-left-radius: 46rpx;
  border-bottom-right-radius: 46rpx;
  padding-bottom: 250rpx;

  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-right: 40rpx;

  .order-header__info {
    max-width: 60vw;
    .info {
      color: #a6c1ff;
      font-size: 28rpx;
    }
    .hospital {
      font-size: 36rpx;
      margin-top: 12rpx;
      word-wrap: break-word;
    }
  }
}

.order-content__warp {
  position: relative;
  top: -200rpx;
  left: 0;
  right: 0;
}
.order-content {
  background: white;
  border-radius: 20rpx;
  margin: 0 30rpx;
  padding: 20rpx 0;

  .content-list {
    padding: 36rpx 0;
    .content-list__item {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 20rpx 0.32rem;
      color: #909399;
      fontweight: normal;
      font-size: 32rpx;

      &.last-item {
        color: #3b71e8;
        font-weight: bold;
        font-size: 36rpx;
        padding: 36rpx 0.32rem 0 0.32rem;
      }
    }
  }
}

.order-detail {
  padding-top: 40rpx;
  padding-bottom: 20rpx;
  text-align: center;
  font-size: 32rpx;
  color: #606266;
}

.use-account {
  margin-top: 20rpx;
  padding: 30rpx;

  .use-account__header {
    font-size: 28rpx;
    color: #666;
  }
  .use-account__selecter {
    display: flex;
    width: 100%;
    gap: 20rpx;
    padding: 30rpx 0;

    .radio-button {
      flex: 1;
    }
  }
}

.order-footer__slogan {
  margin-top: 60rpx;
  width: 100%;
  display: flex;
  justify-content: center;
  align-items: center;

  .slogan-title {
    margin-left: 12rpx;
    font-size: 28rpx;
    color: #666;
  }
}

.order-footer {
  position: absolute;
  left: 0;
  right: 0;
  bottom: 0;

  .order-footer__paybar {
    display: flex;
    align-items: center;
    background: white;
    padding: 20rpx 30rpx;

    .pay-total {
      flex: 1;
    }
    .pay-total__count {
      font-weight: bold;
      font-size: 40rpx;
      color: #3b71e8;
    }
  }
}
</style>
