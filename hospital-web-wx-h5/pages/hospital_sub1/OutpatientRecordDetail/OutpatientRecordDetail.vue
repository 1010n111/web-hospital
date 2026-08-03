<template>
	<view class="page-warpper">
		<view class="list-wrapper" v-if="detail && detail.list">
			<view class="row-wrapper" v-for="(i, index) in detail.list" :key="index">
				<view class="title-wrapper">
					<view class="title">{{i.itemTypeName}}</view>
					<view class="title">单号：{{i.billNo}}</view>
				</view>

				<view class="children-list" v-if="i.children">
					<view class="children-table">
						<view class="children-row" v-for="(j, jindex) in i.children" :key="jindex">
							<view class="itemName">{{j.itemName}}</view>
							<view class="itemPrice">数量：{{j.itemNum}}&nbsp;&nbsp;单价：￥{{j.itemPrice}}</view>
							<view class="itemTotalFee">费用：￥{{j.itemTotalFee}}</view>
						</view>
					</view>
				</view>

				<view class="total-amount">
					<view class="total-label">合计金额：</view>
					￥{{i.famt}}
				</view>
			</view>
		</view>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				registerId: null,
				detail: null
			};
		},
		methods: {
			fetchData() {
				if (!this.registerId) {
					return
				}
				this.$u.api.outpatientRecordDetail({
					registerId: this.registerId
				}).then(res => {
					if (res && res.succeed) {
						this.detail = res.data
					}
				})
			}
		},
		onLoad(options) {
			let {
				registerId
			} = options || {}
			if (!registerId) {
				uni.navigateBack({
					delta: 1
				})
				return
			}
			this.registerId = registerId
		},
		mounted () {
			this.fetchData()
		}
	}
</script>

<style lang="stylus">
.page-warpper {
	min-height 100vh
	background-color #fafafa
	.list-wrapper {
		
		.row-wrapper {
			background-color #fff
			margin-bottom 32rpx
			box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.1)
			.title-wrapper {
				padding 20rpx 32rpx
				border-bottom solid 1rpx #ddd
				.title {
					margin-bottom 8rpx
				}
				.number {
					font-size 12PX
					color #666
				}
			}
			
			.children-list {
				.children-row {
					padding 32rpx
					&:not(:last-child) {
						border-bottom dashed 1rpx #ddd
					}
					.itemName {
					}
					.itemPrice {
						margin-top 8rpx
						font-size 12PX
					}
				}
			}
			
			.total-amount {
				padding 32rpx
				text-align right
				font-weight bold
				color red
				.total-label {
					display inline-block
					font-weight normal
					color #333
				}
			}
		}
	}
}
</style>
