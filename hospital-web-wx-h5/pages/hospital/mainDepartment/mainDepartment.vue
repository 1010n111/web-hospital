<template>
	<view class="main-department-page">
		<view class="department" v-for="dept in list" :key="dept.id" @click="gotoDetail(dept)">
			<view class="bg" :style="{ backgroundImage: 'url(' + dept.imageUrl + ')' }"></view>
			<view class="title-bg"></view>
			<view class="title">{{dept.deptName}}</view>
			<!-- 是否特色科室的描述 -->
			<!-- <u-tag text="特色科室"type="success" v-if="dept.special == 1" class="tag"></u-tag> -->
		</view>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				list: []
			};
		},
		methods: {
			fetchData () {
				this.$u.api.departmentList({
					parentId: null,
					currentId: null,
					special: 1
				}).then(res => {
					if (res && res.succeed) {
						this.list = res.data.list
					}
				})
			},
			gotoDetail (d) {
				uni.navigateTo({
					url: '/pages/hospital/departmentDetail/departmentDetail?departmentId=' + d.id
				})
			}
		},
		mounted() {
			this.fetchData()
		}
	}
</script>

<style lang="stylus">
.main-department-page {
	padding-bottom 40rpx
	.department {
		width calc(100% - 32rpx)
		margin 16rpx 16rpx 0 16rpx
		position relative
		height 340rpx
		border-radius 16rpx
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		overflow hidden
		.bg {
			background-size cover
			background-repeat no-repeat
			position absolute
			left 0
			top 0
			width 100%
			height 100%
			z-index 1
		}
		.title-bg {
			width 100%
			height 80rpx
			background rgba(0, 0, 0, 0.7)
			position absolute
			left 0
			bottom 0
			z-index 2
		}
		.title {
			font-size 14PX
			padding 16rpx
			position absolute
			left 0
			bottom 4rpx
			z-index 3
			color #FFFFFF
		}
		.tag{
			height: 25px
			position absolute
			right 5px
			bottom 10rpx
			z-index 3
		}
	}
}
</style>
