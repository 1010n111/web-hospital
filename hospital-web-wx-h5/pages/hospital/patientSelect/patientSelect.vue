<template>
  <view class="patient-select-page">
    <view class="empty-list">抱歉，暂无就诊人数据</view>
    <view class="list-wrapper">
      <view class="patient" v-for="i in [1, 2, 3, 4, 5]" :key="i">
        <view class="name">张三{{ i }}</view>
        <view class="mobile">手机号：13500009999</view>
        <view class="cardNo">证件号：430512xxxxxxxx9898</view>
      </view>
    </view>
    <view
      class="add-wrapper"
      @click="gotoPage('/pages/hospital/patientCreate/patientCreate')"
    >
      <u-icon name="plus-people-fill" color="#fff" size="40"></u-icon>
      <view class="btn-label">新增就诊人</view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {};
  },
  methods: {
    gotoPage(url) {
      uni.navigateTo({
        url,
      });
    },
  },
};
</script>

<style lang="stylus">
.patient-select-page {
	position relative
	padding-bottom 140rpx
	.list-wrapper {
		width calc(100% - 32rpx)
		margin-left 16rpx
		padding 16rpx
		border solid 1rpx #ddd
		border-radius 16rpx
		overflow hidden
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		.patient {
			padding 32rpx 16rpx
			background-color #fff
			&:not(:last-child) {
				border-bottom dashed 2rpx #ddd
			}
			.name {
				font-size 14PX
				margin-bottom 16rpx
			}
			.mobile {
				font-size 12PX
				color #666
				margin-bottom 8rpx
			}
			.cardNo {
				font-size 12PX
				color #666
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
	.add-wrapper {
		width 100%
		position fixed
		bottom 0
		left 0
		height 110rpx
		text-align center
		color #fff
		background-color #3b71e8
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		z-index 2
		display flex
		justify-content center
		align-items center
		.btn-label {
			margin-left 16rpx
			font-size 16PX
		}
	}
}
</style>
