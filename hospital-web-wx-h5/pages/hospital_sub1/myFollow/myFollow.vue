<template>
	<view class="doctor-follow-page">
		<view v-if="!list || list.length === 0"  style="padding: 180rpx;">
			<u-empty text="抱歉，暂无关注医生" mode="list"></u-empty>
		</view>
		
		<view class="doctor-list" v-if="list && list.length > 0">
			<view class="doctor" v-for="doctor in list" :key="doctor.id" @click="gotoDetailPage(doctor)">
				<view class="detail">
					<view class="avator" :style="{ backgroundImage: 'url(' + doctor.imageUrl + ')' }"></view>
					<view class="info">
						<view class="name">{{doctor.doctorName}}</view>
						<view class="tags">{{doctor.professionalTitle}}</view>
					</view>
				</view>
				
				<view class="btns-wrapper">
					<u-button class="btn-item" size="mini" type="error" @click="unFollowDoctor(doctor.id)">取消关注</u-button>
				</view>
				<view class="des" v-if="false">擅长：xx</view>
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
			unFollowDoctor (doctorId) {
				this.$u.api.doctorFollowCancel({
					doctorId: doctorId
				}).then(res => {
					if (res && res.succeed) {
						uni.showModal({
							title: '提示',
							content: '取消关注医生成功！',
							confirmText: '确定',
							showCancel: false,
							success: () => {
								this.fetchData(1)
							}
						})
					}
				})
			},
			gotoDetailPage (doctor) {
				uni.redirectTo({
					url: '/pages/hospital/doctorDetailByMore/doctorDetailByMore?doctorId=' + doctor.id
				})
			},
			fetchData (pageIndex) {
				this.$u.api.doctorListFollow({
					pageIndex,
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
		onLoad (options) {
		},
		mounted () {
			if (!this.pageInit) {
				this.fetchData(this.pageIndex)
			}
		}
	}
</script>

<style lang="stylus">
.doctor-follow-page {
	padding 32rpx 0
	.btns-wrapper {
		padding-top 32rpx
		overflow hidden
		.btn-item {
			float right
		}
	}
	.doctor-list {
		width calc(100% - 32rpx)
		margin-left 16rpx
		border solid 1rpx #ddd
		border-radius 16rpx
		overflow hidden
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		.doctor {
			padding 32rpx
			&:not(:last-child) {
				border-bottom dashed 1rpx #ddd
			}
			.detail {
				display flex
				.avator {
					width 120rpx
					height 120rpx
					border-radius 16rpx
					overflow hidden
					background-size cover
					background-repeat no-repeat
					box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
				}
				.info {
					padding-left 32rpx
					flex 1
					.name {
						font-size 16PX
						margin-bottom 16rpx
					}
					.tags {
						color #666
					}
				}
			}
			.des {
				margin-top 32rpx
				font-size 12PX
				color #666
				white-space nowrap
				text-overflow ellipsis
				overflow hidden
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
}
</style>
