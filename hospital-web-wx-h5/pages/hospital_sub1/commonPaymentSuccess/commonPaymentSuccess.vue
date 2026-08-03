<template>
	<view class="payment-success-page">
		<view class="tip">恭喜您，支付成功！</view>
		<u-button class="back-btn" type="primary" @click="back">返回页面</u-button>
	</view>
</template>

<script>
	const monitor = require('../../../utils/alipayLogger.js')
	export default {
		data() {
			return {
				
			};
		},
		onLoad(){
			monitor.api({api:"住院缴费",success:true,c1:"taSR_YL",time:200})
		},
		methods: {
			back () {
				uni.navigateBack({
					delta: 1
				})
			}
		}
	}
</script>

<style lang="stylus">
.payment-success-page {
	padding 300rpx 32rpx 0 32rpx
	width 100%
	.tip {
		font-size 18PX
		color #666
		text-align center
		margin-bottom 64rpx
	}
}
</style>
