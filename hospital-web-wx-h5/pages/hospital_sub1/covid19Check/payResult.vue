<!--
 * @ Author: StephenChen
 * @ Create Time: 2022-02-10 11:01:37
 * @ Modified by: StephenChen
 * @ Modified time: 2022-02-10 12:02:59
 * @ Description: 新冠病毒检测订单支付结果
 -->

<template>
  <view class="page-content">
    <view style="padding: 180rpx" v-if="error || !payResult.orderId">
      <u-empty text="抱歉，暂无订单详情" mode="list"></u-empty>
    </view>

    <view class="card" v-else>
      <!-- 标题 -->
      <view class="card-title">{{
        '支付金额：￥' + (payResult.price || 0).toFixed(2)
      }}</view>

      <!-- 详细条目 -->
      <view class="card-item" v-for="item in payResult.items" :key="item.id">
        <view class="card-item_title">{{ item.title || '-' }}</view>
        <view class="card-item_value">{{ item.value || '-' }}</view>
      </view>

      <!-- 二维码 -->
      <view class="card-barcode">
        <w-barcode :options="qrcodeOptions" v-if="qrcodeOptions.code" />
      </view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      qrcodeOptions: {
        width: 560,
        height: 80,
        code: null,
        text: {
          position: 'bottom',
          size: 40,
          padding: 10,
          content: null,
        },
      },
      error: false,
      payResult: {
        orderId: null,
        price: null,
        items: [],
      },
    };
  },
  onLoad(option) {
    this.loadPayResult(option.orderId);
  },
  methods: {
    loadPayResult(orderId) {
      // orderId = '4f6e2adc9e454a49bbdcb88d0eab8fde'; // for test
      this.$u.api
        .covid19OrderPayResult({ orderId })
        .then((res) => {
          if (res && res.succeed) {
            const result = res.data || {};
            const details = [
              {
                id: 'category',
                title: '缴费项目',
                value: (result.FName || '').replace(/（卡点）/g, ''),
              },
              {
                id: 'serviceId',
                title: '门诊号',
                value: result.registerMZNo,
              },
              {
                id: 'orderId',
                title: '订单号',
                value: result.orderId,
              },
              {
                id: 'payStatus',
                title: '当前状态',
                value: result.status,
              },
              {
                id: 'payWay',
                title: '支付方式',
                value: result.payWay,
              },
            ];
            result.items = details;
            this.payResult = result;

            this.qrcodeOptions.code = result.registerMZNo;
            this.qrcodeOptions.text.content = result.registerMZNo;

            this.error = false;
          } else {
            this.error = true;
          }
        })
        .catch(() => {
          this.error = true;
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

.card-title {
	font-size: 1.4em;
  font-weight: bold;
	text-align: center;
	margin-bottom: 30rpx;
}

.card-barcode {
	margin-top: 30rpx;
	width: 80vw;
	display: flex;
	justify-content: center;
	align-items: center;
}

.card-item {
	display: flex;
	justify-content: space-between;
	padding: 10rpx 0;
}
.card-item_value {
	color: gray;
}
</style>
