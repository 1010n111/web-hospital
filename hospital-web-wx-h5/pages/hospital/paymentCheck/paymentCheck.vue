<template>
  <view>
    <view class="loading-wrapper">处理支付状态中，请稍后...</view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      payRecordId: null,
      succeedPageUrl: '',

      retrySize: 0,
    };
  },
  methods: {
    fetchData() {
      if (!this.payRecordId || !this.payRecordId.length) {
        return;
      }
      this.retrySize++;
      if (this.retrySize >= 10) {
        uni.showModal({
          title: '提示',
          content: '获取支付状态失败，请确认！',
          confirmText: '重试',
          cancelText: '查看订单',
          success: (res) => {
            if (res.confirm) {
              this.retrySize = 0;
              this.fetchData();
            } else {
              uni.redirectTo({
                url: this.succeedPageUrl,
              });
            }
          },
        });
        return;
      }

      //#ifdef MP-WEIXIN
      this.$u.api
        .payRecordPaymentWxCheck({
          payRecordId: this.payRecordId,
        })
        .then((res) => {
          if (res && res.succeed && res.data) {
            // 跳转指定url
            uni.redirectTo({
              url: this.succeedPageUrl,
            });
          } else {
            setTimeout(() => this.fetchData(), 1500);
          }
        })
        .catch((e) => setTimeout(() => this.fetchData(), 1500));
      //#endif

      //#ifdef MP-ALIPAY
      this.$u.api
        .payRecordPaymentAliCheck({
          payRecordId: this.payRecordId,
        })
        .then((res) => {
          if (res && res.succeed && res.data) {
            // 跳转指定url
            uni.redirectTo({
              url: this.succeedPageUrl,
            });
          } else {
            setTimeout(() => this.fetchData(), 1500);
          }
        })
        .catch((e) => setTimeout(() => this.fetchData(), 1500));
      //#endif
	    
	  //#ifdef H5
	  this.$u.api
	    .payRecordPaymentWxCheck({
	      payRecordId: this.payRecordId,
	    })
	    .then((res) => {
	      if (res && res.succeed && res.data) {
	        // 跳转指定url
	        uni.redirectTo({
	          url: this.succeedPageUrl,
	        });
	      } else {
	        setTimeout(() => this.fetchData(), 1500);
	      }
	    })
	    .catch((e) => setTimeout(() => this.fetchData(), 1500));
	  //#endif
    },
  },
  onLoad(options) {
    let { payRecordId, succeedPageUrl } = options || {};
    console.log('check page options:', JSON.stringify(options));
    this.payRecordId = payRecordId;
    this.succeedPageUrl = decodeURIComponent(succeedPageUrl || '');
    if (
      !payRecordId ||
      !payRecordId.length ||
      !succeedPageUrl ||
      !succeedPageUrl.length
    ) {
      uni.showModal({
        title: '提示',
        content: '缺少必要参数，支付ID',
        showCancel: false,
        confirmText: '知道了',
        success: () => {
          uni.navigateBack({
            delta: 1,
          });
        },
      });
      return;
    }
    this.retrySize = 0;
    this.fetchData();
  },
};
</script>

<style lang="stylus">
.loading-wrapper {
	height: 750rpx;
	line-height: 750rpx;
	font-size: 14PX;
	color: #666;
	text-align: center;
}
</style>
