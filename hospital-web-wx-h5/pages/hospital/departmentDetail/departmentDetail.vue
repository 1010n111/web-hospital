<template>
  <view class="department-detail-page">
    <view class="empty-list" v-if="!detail">获取数据中，请稍后...</view>
    <view class="detail" v-if="detail">
      <view
        v-if="false"
        class="bg"
        :style="{
          backgroundImage:
            'url(https://ss0.bdstatic.com/70cFuHSh_Q1YnxGkpoWK1HF6hhy/it/u=3899960767,1190370199&fm=26&gp=0.jpg)',
        }"
      ></view>
      <view class="more-line">
        <view class="label">科室</view>
        <view class="des">{{ detail.deptName || '-' }}</view>
      </view>
      <view class="more-line">
        <view class="label">地址</view>
        <view class="des">{{ detail.position || '-' }}</view>
      </view>
      <view class="more-line">
        <view class="label">电话</view>
        <view class="des">{{ detail.telephone || '-' }}</view>
      </view>
      <view class="more-line">
        <view class="label">简介</view>
        <view class="des">
          <mp-html :content="detail.introduction || '-'" />
        </view>
      </view>
    </view>
  </view>
</template>

<script>
import mpHtml from 'mp-html/dist/uni-app/components/mp-html/mp-html';

export default {
  components: {
    mpHtml,
  },
  data() {
    return {
      departmentId: null,
      detail: null,
    };
  },
  methods: {
    fetchData() {
      this.$u.api
        .departmentDetail({
          departmentId: this.departmentId,
        })
        .then((res) => {
          if (res && res.succeed) {
            this.detail = res.data;
          }
        });
    },
  },
  mounted() {
    this.fetchData();
  },
  onLoad(options) {
    let { departmentId } = options || {};
    this.departmentId = departmentId;
    if (!this.departmentId) {
      uni.showModal({
        title: '提示',
        content: '科室ID参数不能为空',
        showCancel: false,
        success: () => {
          uni.navigateBack({
            delta: 1,
          });
        },
      });
    }
  },
};
</script>

<style lang="stylus">
.department-detail-page {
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
	.detail {
		width calc(100% - 64rpx)
		background-color #ffffff
		border-radius 32rpx
		margin-left 32rpx
		margin-top 32rpx
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		padding 32rpx
		box-sizing border-box
		overflow hidden
		.bg {
			background-size cover
			background-repeat no-repeat
			width 100%
			height 340rpx
			border-radius 32rpx
			overflow hidden
		}
		.more-line {
			&:not(:last-child) {
				margin-bottom 32rpx
			}
			.label {
				font-size 12PX
				color #666666
			}
			.des {
				font-size 14PX
				margin-top 8rpx
			}
		}
	}
}
</style>
