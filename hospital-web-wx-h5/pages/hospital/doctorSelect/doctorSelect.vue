<template>
	<view class="doctor-select-page">
		<view class="empty-list" v-if="!list || list.length === 0">抱歉，暂无排班医生!</view>
		
		<view class="doctor-list" v-if="list && list.length > 0">
			<view class="doctor" v-for="doctor in list" :key="doctor.id" @click="gotoDetailPage(doctor)">
				<view class="detail">
					<view class="avator" :style="{ backgroundImage: 'url(' + doctor.imageUrl + ')' }"></view>
					<view class="info">
						<view class="name">{{doctor.doctorName}}</view>
						<view class="tags">{{doctor.professionalTitle}}</view>
					</view>
					<!-- 是否特色的描述 -->
					<u-tag text="特色专家"type="success" v-if="doctor.special == 1" class="tag"></u-tag>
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
				departmentId: null,
				pageIndex: 1,
				pageInit: false,
				list: []
			};
		},
		methods: {
			gotoDetailPage (doctor) {
				uni.redirectTo({
					url: '/pages/hospital/doctorDetailByMore/doctorDetailByMore?doctorId=' + doctor.id
				})
			},
			fetchData (pageIndex) {
				this.$u.api.doctorList({
					pageIndex,
					departmentId: this.departmentId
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
			let { departmentId } = options || {}
			this.departmentId = departmentId
		},
		mounted () {
			if (!this.pageInit) {
				this.fetchData(this.pageIndex)
			}
		}
	}
</script>

<style lang="stylus">
.doctor-select-page {
	padding 32rpx 0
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
				align-items: center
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
				.tag{
					height: 25px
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
