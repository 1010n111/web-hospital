<template>
  <view class="message-detail-page">
    <view v-if="'success' === status" class="msg-item">
      <view class="title">
        {{ detail.title || '' }}
      </view>
      <view class="date">{{ detail.time || '' }}</view>
      <view class="content">{{ detail.content || '' }}</view>
    </view>

    <view class="msg-loading" v-if="'loading' === status">消息加载中...</view>
    <view class="msg-error" v-if="'error' === status"
      >消息加载异常，请稍后重试
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      id: null,
      detail: null,
      status: 'loading', // loading-加载中，error-加载异常，success-加载成功
    };
  },
  methods: {
    fetchData() {
      if (!this.id) {
        this.status = 'error';
        return;
      }
      this.status = 'loading';
      this.$u.api
        .messageDetail({
          id: this.id,
        })
        .then((res) => {
          if (res && res.succeed) {
            this.detail = res.data;
            this.status = 'success';
          } else {
            this.status = 'error';
          }
        })
        .catch(() => {
          this.status = 'error';
        });
    },
  },
  onLoad(options) {
    let { id } = options;
    if (!id) {
      uni.showModal({
        title: '提示',
        content: '消息ID参数不能为空',
        showCancel: false,
        success() {
          uni.navigateBack({
            delta: 1,
          });
        },
      });
    }
    this.id = id;
  },
  mounted() {
    this.fetchData();
  },
};
</script>

<style lang="stylus">
.message-detail-page {
	min-height: 100vh;
	background-color: #fafafa;
	.msg-item {
		padding: 32rpx;
		margin-bottom: 32rpx;
		background-color: #fff;
		box-shadow: 0 0 16rpx 1rpx rgba(0, 0, 0, 0.1);

		.title {
			font-size: 14PX;
			font-weight: bold;
			margin-bottom: 16rpx;
		}
		.date {
			font-size: 12PX;
			color: #666;
			margin-bottom: 16rpx;
		}
		.content {
			font-size: 14PX;
		}
	}

	.msg-loading, .msg-error {
		height: 100vh;
		display: flex;
    justify-content: center;
    align-items: center;
	}
}
</style>
