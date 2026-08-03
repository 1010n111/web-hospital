<template>
  <view class="register-page">
    <view
      class="department-wrapper"
      @click="gotoPage('/pages/hospital/departmentSelect/departmentSelect')"
    >
      <u-icon name="plus-circle-fill" color="#ddd" size="70"></u-icon>
      <view class="title">点击选择科室</view>
    </view>

    <view
      class="patient-wrapper"
      @click="gotoPage('/pages/hospital/patientSelect/patientSelect')"
    >
      <u-icon name="plus-people-fill" color="#ddd" size="70"></u-icon>
      <view class="title">点击选择就诊人</view>
    </view>

    <view class="submit-btn">确认挂号</view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      isFirst: true,
    };
  },
  methods: {
    gotoPage(url) {
      uni.navigateTo({
        url,
      });
    },
  },
  mounted() {
    if (this.isFirst) {
      // 首次直接打开科室选择
      this.isFirst = false;
      this.gotoPage('/pages/hospital/departmentSelect/departmentSelect');
    }
  },
};
</script>

<style lang="stylus">
.register-page {
	.submit-btn {
		margin-top 48rpx
		background-color #3b71e8
		color #fff
		width calc(100% - 32rpx)
		height 90rpx
		line-height 90rpx
		border-radius 16rpx
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		font-size 16PX
		text-align center
		margin-left 16rpx
	}
	.patient-wrapper {
		border dashed 4rpx #3b71e8
		background-color #fff
		border-radius 16rpx
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		width calc(100% - 32rpx)
		margin-left 16rpx
		margin-top 32rpx
		display flex
		justify-content center
		align-items center
		flex-direction column
		height 240rpx
		.title {
			font-size 16PX
			margin-top 16rpx
		}
	}
	.department-wrapper {
		border dashed 4rpx #3b71e8
		background-color #fff
		border-radius 16rpx
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		width calc(100% - 32rpx)
		margin-left 16rpx
		margin-top 32rpx
		display flex
		justify-content center
		align-items center
		flex-direction column
		height 240rpx
		.title {
			font-size 16PX
			margin-top 16rpx
		}
	}
}
</style>
