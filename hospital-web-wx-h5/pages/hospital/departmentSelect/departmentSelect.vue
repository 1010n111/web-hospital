<template>
	<view class="department-select-page" :style="{paddingTop: current ? '180rpx' : '0'}">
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
				<!-- 是否特色科室的描述 -->
				<u-tag text="特色科室"type="success" v-if="department.special == 1" class="tag"></u-tag>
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
					}else{
						//错误的话 要提示一下
						var obj = {
						  icon: 'error',
						  title: '获取门诊列表失败',
						}
						uni.showToast()
					}
				})
			},
			departmentClick (department) {
				if (!department.hasChildren) {
					uni.navigateTo({
						url: '/pages/hospital/doctorSelect/doctorSelect?departmentId=' + department.id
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
.department-select-page {
	position relative
	padding-bottom 40rpx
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
		border solid 1rpx #ddd
		border-radius 16rpx
		overflow hidden
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		.item-wrapper:not(:last-child) {
			border-bottom #ddd dashed 2rpx
		}
		.item-wrapper {
			min-height 100rpx
			line-height normal
			display: flex
			align-items: center
			position relative
			box-sizing border-box
			padding-right 96rpx
			.name {
				flex 1
				min-width 0
				line-height 40rpx
				white-space normal
				word-break break-all
				position relative
				z-index 1
				padding-left 32rpx
				padding-right 32rpx
			}
			.tag{
				height: 25px
			}
			.right-arrow {
				position absolute
				right 0
				top 0
				bottom 0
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
