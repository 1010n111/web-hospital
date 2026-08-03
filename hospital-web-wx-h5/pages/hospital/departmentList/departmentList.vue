<template>
	<view class="department-list-page" :style="{paddingTop: current ? '180rpx' : '0'}">
		<view class="current-wrapper" v-if="current">
			<view class="detail">
				<view class="name">口腔科</view>
				<view class="des">简短描述，描述</view>
				<view class="back-btn-wrapper">
					<u-icon name="arrow-left" size="28"></u-icon>
					返回上一级科室
				</view>
			</view>
		</view>
		
		<view class="empty-list" v-if="!list || list.length === 0">抱歉，暂无科室数据</view>
		
		<view class="list-wrapper" v-if="list && list.length > 0">
			<view class="item-wrapper" v-for="department in list" :key="department.id" @click="departmentClick(department)">
				<view class="name">{{department.deptName}}</view>
				<view class="right-arrow" v-if="department.hasChildren">
					<u-icon name="arrow-right" size="28" color="#999999"></u-icon>
				</view>
			</view>
		</view>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				current: null,
				list: []
			};
		},
		methods: {
			fetchData () {
				this.$u.api.departmentList({
					parentId: null,
					currentId: null
				}).then(res => {
					if (res && res.succeed) {
						this.list = res.data.list
					}
				})
			},
			departmentClick (department) {
				if (!department.hasChildren) {
					uni.navigateTo({
						url: '/pages/hospital/departmentDetail/departmentDetail?departmentId=' + department.id
					})
				}
			}
		},
		mounted () {
			this.fetchData()
		}
	}
</script>

<style lang="stylus">
.department-list-page {
	position relative
	padding-top 180rpx
	padding-bottom 32rpx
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
	.current-wrapper {
		display flex
		border-bottom #ddd solid 1rpx
		width 100%
		padding 16rpx
		box-sizing border-box
		background-color #ffffff
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		height 180rpx
		
		flex-direction column
		justify-content center
		position absolute
		top 0
		left 0
		z-index 2
		.detail {
			.name {
				font-size 16PX
			}
			.tag{
				margin-left: 10px;
			}
			.des {
				margin-top 8rpx
				font-size 14PX
				color #666
			}
			.back-btn-wrapper {
				margin-top 16rpx
				color #2B85E4
				text-decoration underline
				font-size 14PX
			}
		}
	}
	.list-wrapper {
		position relative
		z-index 1
		width calc(100% - 32rpx)
		margin-left 16rpx
		margin-top 16rpx
		padding 16rpx
		border solid 1rpx #ddd
		border-radius 16rpx
		overflow hidden
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		.item-wrapper:not(:last-child) {
			border-bottom #ddd dashed 2rpx
		}
		.item-wrapper {
			height 110rpx
			line-height 110rpx
			position relative
			box-sizing border-box
			.name {
				width calc(100% - 140rpx)
				-ms-text-overflow ellipsis
				text-overflow ellipsis
				white-space nowrap
				overflow hidden
				position relative
				z-index 1
				padding-left 16rpx
			}
			.right-arrow {
				position absolute
				right 0
				top 0
				height 100%
				padding 0 32rpx
				z-index 2
				display flex
				flex-direction column
				justify-content center
				line-height normal
			}
		}
	}
}
</style>
