<template>
	<view class="register-detail-page">
		
		<view class="empty-list" v-if="!detail">详情数据加载中...</view>
		<template v-else>
			<view class="detail-wrapper">
				<view class="avator" :style="{ backgroundImage: 'url(https://ss2.bdstatic.com/70cFvnSh_Q1YnxGkpoWK1HF6hhy/it/u=3554138798,2921432782&fm=26&gp=0.jpg)' }"></view>
				<view class="info-wrapper">
					<view class="name">{{detail.doctorName}}</view>
					<view class="tags">{{detail.deptName}}</view>
				</view>
			</view>
			
			<view class="info-wrapper">
				<view class="info-row">
					<view class="row-label">预约科室：</view>
					<view class="row-val">{{detail.deptName}}</view>
				</view>
				<view class="info-row">
					<view class="row-label">挂号费用：</view>
					<view class="row-val">￥{{detail.regFee}}</view>
				</view>
				<view class="info-row">
					<view class="row-label">支付状态：</view>
					<view class="row-val">{{statusMap[detail.status] ? statusMap[detail.status] : detail.status}}</view>
				</view>
				<view class="info-row">
					<view class="row-label">就诊人：</view>
					<view class="row-val">{{detail.patientName}}</view>
				</view>
				<view class="info-row">
					<view class="row-label">就诊时间：</view>
					<view class="row-val">{{detail.visitDate}} {{detail.beginTime}}~{{detail.endTime}}</view>
				</view>
				<view class="info-row">
					<view class="row-label">就诊人手机：</view>
					<view class="row-val">{{detail.patientMobile}}</view>
				</view>
			</view>
		</template>
	</view>
</template>

<script>
	const monitor = require('../../../utils/alipayLogger.js');
	export default {
		data() {
			return {
				id: null,
				detail: null,
				statusMap: {
					0: '未支付',
					1: '已支付',
					2: '已就诊',
					3: '已取消',
					4: '已过期'
				}
			};
		},
		methods: {
			fetchData () {
				if (!this.id) {
					return
				}
				this.$u.api.registerRecordDetail({
					registerRecordId: this.id
				}).then(res => {
					if (res && res.succeed) {
						this.detail = res.data
					} else {
						uni.showModal({
							title: '提示',
							content: '获取详情数据失败，请重试！',
							showCancel: false,
							success() {
								uni.navigateBack({
									delta: 1
								})
							}
						})
					}
				})
			}
		},
		mounted () {
			this.fetchData()
		},
		onLoad(options) {
			monitor.api({api:"预约挂号",success:true,c1:"taSR_YL",time:200})
			monitor.api({api:"挂号缴费",success:true,c1:"taSR_YL",time:200})
			let { id } = options || {}
			if (!id) {
				uni.showModal({
					title: '提示',
					content: '缺少ID参数',
					showCancel: false,
					success() {
						uni.navigateBack({
							delta: 1
						})
					}
				})
				return
			}
			this.id = id
		}
	}
</script>

<style lang="stylus">
.register-detail-page {
	background-color: #fafafa;
	min-height: 100vh;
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
	.info-wrapper {
		background-color #fff
		padding 32rpx
		.info-row {
			margin-bottom 16rpx
			font-size: 14PX;
			.row-label {
				color: #666
				display inline-block
			}
			.row-val {
				display inline-block
			}
		}
	}
	.detail-wrapper {
		height 164rpx
		padding 32rpx
		display flex
		justify-content center
		align-items center
		background-color #fff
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
