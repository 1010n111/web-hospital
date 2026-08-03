<template>
	<view class="dicom-page">
		<!-- 工具栏 -->
		<view class="tools-content">
			<scroll-view class="toos-scroll" scroll-x="true" :scroll-with-animation="true"
				:scroll-into-view="'tool-'+ toolIndex">
				<view :id="'tool-' + index" :class="['tool', {'active': toolIndex == index}]" v-for="(item,index) in toolIcons"
					:key="index" @click="handleToolsClick(index, item)">
					<view class="inner">
						<image :src="`../../../static/icons/${item.icon}.svg`"></image>
					</view>
				</view>
			</scroll-view>
		</view>
		<!-- layout -->
<!-- 		<view class="layout-content">
			<view class="grid" v-for="(item,index) in 9">
			</view>
		</view> -->
		<!-- dicom主影像-->
		<view class="main-content">
			<dicomview ref="mainDicom" dicomId="main" :imgurl="mainImg" :showTool="true" :toolType="toolType" width="100%"
				height="900rpx">
			</dicomview>
			<!-- 滑动条 -->
			<view class="slider-content" v-if="selectSeries.imageUrls.length > 1">
				<slider min="1" :max="selectSeries.imageUrls.length" :value="imageSelectIndex+1" activeColor="gray"
					:block-size="22" @changing="handleSliderChanged" @change="handleSliderChanged" show-value />
			</view>
		</view>
		<!-- 页码 -->
		<view class="total-content">
			{{imageSelectIndex+1}}/{{selectSeries.imageUrls.length}}
		</view>
		<!-- 影像series分组 -->
		<view class="switch-content">
			<scroll-view class="scroll-content" scroll-x="true" :scroll-with-animation="true"
				:scroll-into-view="'tab-'+ seriesSelectIndex">
				<view class="dicom-group" v-for="(item,index) in series" :key="index" :id="'tab-' + index"
					@click="handleSeriesClick(index)">
					<dicomview :dicomId="`series_${item.seriesInstanceUid}_${index}`" :imgurl="item.imageUrls[0].url" width="100%"
						height="200rpx">
					</dicomview>
					<view class="text">
						<text>{{item.imageUrls.length}}张</text>
					</view>
				</view>
			</scroll-view>
		</view>
	</view>
</template>

<script>
	import dicomview from '@/components/yuanzhen-dcmView/dcmview.vue'
	// import { series, series1 } from '@/common/mock.js'
	import {
		debounce
	} from '@/utils/utils.js'
	export default {
		data() {
			return {
				mainImg: '', // 主影像
				series: [], // 序列数组
				seriesSelectIndex: 0, // 序列索引
				selectSeries: null, // 选中序列
				imageSelectIndex: 0, // dicom索引
				toolType: 'Wwwc',
				toolIcons: [
					// {
					// 	icon: 'cursor',
					// 	toolName: 'DisableAll'
					// },
					{
						icon: 'ww',
						toolName: 'Wwwc'
					}, {
						icon: 'length',
						toolName: 'Length'
					}, {
						icon: 'angle',
						toolName: 'Angle'
					}, {
						icon: 'magnify',
						toolName: 'Magnify'
					}, {
						icon: 'pan',
						toolName: 'Pan'
					}, {
						icon: 'ellipse',
						toolName: 'EllipticalRoi'
					}, {
						icon: 'rectangle',
						toolName: 'RectangleRoi'
					}, {
						icon: 'freehand',
						toolName: 'FreehandRoi'
					}, {
						icon: 'zoom',
						toolName: 'ZoomTouchPinch'
					}, {
						icon: 'probe',
						toolName: 'Probe'
					}, {
						icon: 'rotate',
						toolName: 'Rotate'
					}, {
						icon: 'hFlip',
						toolName: 'HFlip'
					}, {
						icon: 'vFlip',
						toolName: 'VFlip'
					},
					// {
					// 	icon: 'camera',
					// 	toolName: 'SaveImage'
					// },
					{
						icon: 'refresh',
						toolName: 'Reset'
					}
					// {
					// 	icon: 'trash',
					// 	toolName: 'Clear'
					// }
				],
				toolIndex: 0
			};
		},
		components: {
			dicomview
		},
		onLoad(options) {
			const {
				series
			} = JSON.parse(options.reportData) || {};

			this.series = series
			this.selectSeries = this.series[this.seriesSelectIndex]
			this.mainImg = this.selectSeries.imageUrls[0]['url']
		},
		methods: {
			// 工具栏点击
			handleToolsClick(index, item) {
				const {
					toolName
				} = item
				this.toolIndex = index
				this.toolType = toolName
				this.$nextTick(() => {
					this.$refs.mainDicom.handleToos()
				})
			},
			// 序列变化逻辑
			onSeriesChanged() {
				this.selectSeries = this.series[this.seriesSelectIndex]
				this.imageSelectIndex = 0
				this.onDicomUrlChanged()
			},
			// dicom变化逻辑
			onDicomUrlChanged: debounce(function() {
				this.mainImg = this.selectSeries.imageUrls[this.imageSelectIndex]['url']
				this.$nextTick(() => {
					this.$refs.mainDicom.changeDicomUrl()
				})
			}, 2),
			// slider值变化回调
			handleSliderChanged(e) {
				this.imageSelectIndex = e.detail.value - 1
				this.onDicomUrlChanged()
			},
			// 序列点击
			handleSeriesClick(index) {
				this.seriesSelectIndex = index
				this.onSeriesChanged()
			},
		},
	}
</script>

<style lang="stylus" scoped>
	.dicom-page {
		padding: 16rpx;
		
		.layout-content {
			display: grid;
			grid-template-rows: repeat(3, 25rpx);
			grid-template-columns: repeat(3, 25rpx);
			gap: 2rpx;
			.grid {
				background-color: #AAAAAA;
			}
		}

		.tools-content {
			background-color: white;
			padding: 20rpx;
			margin-bottom: 16rpx;

			.toos-scroll {
				white-space: nowrap;
				height: 50rpx;
				display: flex;
				align-items: center;
			}

			.tool {
				width: 50rpx;
				height: 50rpx;
				display: inline-block;
				border-radius: 8rpx;
				margin-right: 10rpx;
			}

			.active {
				background-color: gray;
			}

			.inner {
				width: 100%;
				height: 100%;
				display: flex;
				align-items: center;
				justify-content: center;
			}
		}

		.main-content {
			position: relative;

			.slider-content {
				width: 100%;
				position: absolute;
				z-index: 99;
				bottom: 0;
				left: 0;
			}
		}

		.total-content {
			display: flex;
			align-items: center;
			justify-content: center;
			font-size: 32rpx;
			font-weight: bold;
		}

		.switch-content {
			width: 100%;
			display: flex;
			align-items: center;
			justify-content: center;

			.scroll-content {
				margin-top: 16rpx;
				white-space: nowrap;
				width: 100%;
				height: 250rpx;
				margin: 0rpx 20rpx;
			}

			.dicom-group {
				display: inline-block;
				width: 200rpx;
				height: 250rpx;
				margin-left: 20rpx;
				border-radius: 10rpx;
				overflow: hidden;

				.text {
					width: 100%;
					margin-top: 5rpx;
					display: flex;
					align-items: center;
					justify-content: center;
					background-color: gray;
					color: white;
					height: 50rpx;
				}
			}

			.dicom-group:last-child {
				margin-right: 20rpx;
			}

		}
	}
</style>