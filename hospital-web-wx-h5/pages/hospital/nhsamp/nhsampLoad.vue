<!--
 * @ Author: StephenChen
 * @ Create Time: 2022-12-26 20:34:24
 * @ Modified by: StephenChen
 * @ Modified time: 2022-12-26 20:35:14
 * @ Description: 支付宝医保卡支付授权回调页面
 -->

<template>
  <div>
    <div class="loading-wrapper">授权状态处理中，请稍后...</div>
  </div>
</template>

<script>
import queryString from 'query-string';
import { paymentMixin } from '../../../common/payment';
import { alipayAuth } from '../../../utils/alipayAuth';

export default {
  mixins: [paymentMixin],
  data() {
    return {};
  },
  onLoad(options) {
    this.checkAuth(options);
  },
  methods: {
    async checkAuth(options) {
      const { resultCode, jump } = options || {};
      let page = '';

      if ('SUCCESS' === resultCode) {
        console.log('用户医保卡已授权');

        // 用户同意授权
        if (!jump || jump !== '0') {
          try {
            // 二次授权
            const callPage = 'pages/hospital/nhsamp/nhsampLoad';
            const callUrl = `alipays://platformapi/startapp?appId=${
              this.appId
            }&page=${encodeURIComponent(callPage)}`;

            // 医保授权
            const scopes = ['nhsamp', 'auth_user'];
            await alipayAuth(this, scopes);

            const res = await this.$u.api.alipayMedicalAuth({ callUrl });
            if (!(res || {}).succeed) throw new Error((res || {}).codeMsg);

            const { jump = '1', authId, medialAuthId } = (res || {}).data || {};
            if (jump !== '0') throw new Error();

            options.authId = authId;
            options.medialAuthId = medialAuthId;
          } catch (error) {
            console.log('尝试二次失败', JSON.stringify(error));
            uni.showModal({
              title: '提示',
              content: (error || {}).message || '遇到意外错误，请重试',
              confirmText: '重试',
              success: (res) => {
                if (res.confirm) {
                  this.checkAuth(options);
                } else {
                  // 跳转回到发起医保支付的页面
                  const orderPath = this.vuex_order_path;
                  if (orderPath && orderPath.length) {
                    uni.redirectTo({ url: orderPath });
                    return;
                  }

                  // 保底返回首页
                  uni.reLaunch({ url: '/pages/hospital/home/home' });
                }
              },
            });
          }
        }
        // 医保订单
        page = `/pages/hospital/nhsamp/nhsampOrder?${queryString.stringify(
          options,
        )}`;
      } else {
        // 用户取消授权
        console.log('用户医保卡取消授权');

        // 跳转回到发起医保支付的页面
        const orderPath = this.vuex_order_path;
        if (orderPath && orderPath.length) {
          uni.redirectTo({ url: orderPath });
          return;
        }

        // 保底跳转到自费订单页面
        page = `/pages/hospital/nhsamp/nhsampOrder?${queryString.stringify(
          options,
        )}`;
      }
      // 跳转订单页面
      uni.redirectTo({ url: page });
    },
  },
};
</script>

<style lang="scss" scoped>
.loading-wrapper {
  height: 750rpx;
  line-height: 750rpx;
  font-size: 14px;
  color: #666;
  text-align: center;
}
</style>
