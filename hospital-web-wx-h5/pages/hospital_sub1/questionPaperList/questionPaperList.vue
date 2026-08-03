<template>
	<view class="questionPaperPage">
		<view v-if="!list || list.length === 0" style="padding: 180rpx;">
			<u-empty text="抱歉，暂无问卷数据" mode="list"></u-empty>
		</view>
		<view class="list">
			<view class="itemWrapper" v-for="i in list" :key="i.id" @click="gotoDetail(i.id)">
				<view class="title">{{i.title}}</view>
				<view class="des">{{i.createTime}}</view>
			</view>
		</view>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				pageIndex: 1,
				pageInit: false,
				list: []
			};
		},
		methods: {
			gotoDetail (id) {
				uni.navigateTo({
					url: '/pages/hospital_sub1/questionPaperDetail/questionPaperDetail?id=' + id
				})
			},
			fetchData(pageIndex) {
				this.$u.api.questionnaireList({
					pageIndex
				}).then(res => {
					uni.stopPullDownRefresh()
					
					if (res && res.succeed) {
						let {
							pageIndex,
							pageSize,
							rows = [],
							total
						} = res.data || {}
						
						this.pageIndex = pageIndex
						this.pageInit = true
						if (pageIndex > 1) {
							this.list = [
								...this.list,
								...rows
							]
						} else {
							this.list = rows
						}
						if (pageIndex != 1 && rows.length <= 0) {
							uni.showToast({
								icon: 'none',
								title: '已经没有更多数据啦！'
							})
						}
					}
				}).catch(e => {
					uni.stopPullDownRefresh()
				})
			}
		},
		onPullDownRefresh () {
			this.fetchData(1)
		},
		onReachBottom () {
			this.fetchData(this.pageIndex + 1)
		},
		mounted() {
			console.log(111111)
			if (!this.pageInit) {
				this.fetchData(this.pageIndex)
			}
		}
	}
</script>

<style lang="stylus">
.questionPaperPage {
	position: relative;
	min-height: 100vh;
	width: 100%;
	.list {
		padding-bottom: 40rpx;
		.itemWrapper {
			padding: 32rpx;
			background-color: #fff;
			border-bottom: solid 1px #ddd;
			.title {
				font-size: 14PX;
			}
			.des {
				margin-top: 16rpx;
				font-size: 14PX;
				color: #666;
			}
		}
	}
}
</style>
