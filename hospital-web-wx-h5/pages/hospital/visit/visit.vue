<template>
  <view class="visit-page">
    <view class="fun-title">门诊中心</view>

    <u-grid :col="3">
      <u-grid-item
        @click="gotoPage('/pages/hospital/departmentSelect/departmentSelect')"
      >
        <u-icon color="#3b71e8" name="plus" :size="50"></u-icon>
        <view class="grid-text">门诊挂号</view>
      </u-grid-item>
      <u-grid-item
        @click="
          gotoPage('/pages/hospital_sub1/OutpatientRecord/OutpatientRecord')
        "
      >
        <u-icon color="#3b71e8" name="order" :size="50"></u-icon>
        <view class="grid-text">门诊清单</view>
      </u-grid-item>
      <u-grid-item
        @click="gotoPage('/pages/hospital_sub1/CheckReport/CheckReport')"
      >
        <u-icon color="#3b71e8" name="file-text" :size="50"></u-icon>
        <view class="grid-text">检验报告</view>
      </u-grid-item>
      <u-grid-item
        @click="gotoPage('/pages/hospital_sub1/TestReport/TestReport')"
      >
        <u-icon color="#3b71e8" name="file-text" :size="50"></u-icon>
        <view class="grid-text">检查报告</view>
      </u-grid-item>
    </u-grid>

    <view class="fun-title" style="margin-top: 32rpx">住院中心</view>
    <u-grid :col="3">
      <u-grid-item
        @click="
          gotoPage('/pages/hospital_sub1/inpatientRecord/inpatientRecord')
        "
      >
        <u-icon color="#3b71e8" name="rmb-circle" :size="50"></u-icon>
        <view class="grid-text">交预缴金</view>
      </u-grid-item>
    </u-grid>
  </view>
</template>

<script>
export default {
  data() {
    return {};
  },
  methods: {
    gotoPage(url) {
      if (!url) {
        return;
      }
      uni.navigateTo({
        url,
      });
    },
  },
};
</script>

<style lang="stylus">
.visit-page {
	background-color #fafafa
	padding-bottom 40rpx
	min-height 100vh
	.grid-text {
		margin-top 16rpx
	}
	.fun-title {
		font-size 12PX
		color #666
		padding 32rpx
		font-weight bold
	}
}
</style>
