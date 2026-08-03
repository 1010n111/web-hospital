<template>
	<view class="test-page">
		<!-- 顶部样式 -->
		<view class="top-wrapper">
			<view class="title">{{ reportData.checkItem || '报告详情' }}</view>
			<view class="download" @click="downloadPDF">报告下载</view>
		</view>
		<!-- 报告内容 -->
		<view v-if="reportData" class="detail-wrapper">
			<view class="row">
				<view>检查部位: <text>{{ reportData.examination || '无' }} </text></view>
				<view>检查所见: <text>{{ reportData.imageDisplay }}</text></view>
				<view>诊断意见: <text>{{ reportData.diagnosis }} </text></view>
				<view>影像提示: <text>{{ reportData.imageTips }}</text></view>
			</view>
		</view>
		<!-- 无数据样式 -->
		<view v-else style="padding: 180rpx">
			<u-empty text="抱歉，暂无影像报告数据" mode="data"></u-empty>
		</view>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				reportData: {},
			};
		},
		methods: {
			// 下载pdf
			downloadPDF() {
				if (this.reportData.reportUrl) {
					window.open(this.reportData.reportUrl)
				} else {
					uni.showToast({
						icon: 'none',
						title: '暂无检验报告！',
					});
				}
			}
		},
		onLoad(options) {
			this.reportData = JSON.parse(options.reportData) || ''
			console.log(this.reportData)
		},
	};
</script>

<style lang="stylus">
	.test-page {
		min-height: 100vh;
		background-color: #fafafa;

		.top-wrapper {
			background-color: #3b71e8;
			color: #fff;
			padding: 32rpx;
			display: flex;
			align-items: center;
			justify-content: space-between;

			.download {
				width: 140rpx;
				text-align: center;
				background-color: #fff;
				color: #3b71e8;
				padding: 10rpx 0;
				border-radius: 4rpx;
			}
		}

		.detail-wrapper {
			.row {
				margin 20rpx;
				border-radius 15rpx;

				view {
					font-weight 400;
					font-size 35rpx;
					color #000000;
					padding 15rpx;
				}

				text {
					padding 10rpx;
					color: #9A9A9A;
					font-size: 30rpx;
				}
			}
		}
	}
</style>