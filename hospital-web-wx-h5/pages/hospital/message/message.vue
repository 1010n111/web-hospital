<template>
  <view class="message-page">
    <u-tabs
      :list="tabbars"
      :is-scroll="false"
      :current="current"
      @change="change"
      active-color="#3b71e8"
    ></u-tabs>

    <view v-if="!list || list.length === 0" style="padding: 180rpx">
      <u-empty
        :text="'抱歉，暂无' + tabbars[current].name"
        mode="list"
      ></u-empty>
    </view>

    <view class="msg-list" v-if="list && list.length > 0">
      <view
        class="msg-item"
        v-for="msg in list"
        :key="msg.id"
        @click="messageDetail(msg)"
      >
        <view class="title">
          <view class="tag" v-if="msg.status === 0">未读</view>
          {{ msg.title }}
        </view>
        <view class="date">{{ msg.time }}</view>
        <view class="content">{{ msg.content }}</view>
      </view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      tabbars: [
        { name: '智能提醒', type: '3' },
        { name: '交易消息', type: '2' },
        { name: '系统消息', type: '1' },
      ],
      current: 0,
      pageIndex: 1,
      list: [],
    };
  },
  methods: {
    messageDetail(msg) {
      uni.navigateTo({
        url: '/pages/hospital_sub1/messageDetail/messageDetail?id=' + msg.id,
      });
      msg.status = 1; // 标识为已读
    },
    change(index) {
      this.current = index;
      this.fetchData(1);
    },
    fetchData(pageIndex) {
      this.$u.api
        .messageList({
          pageIndex,
          type: this.tabbars[this.current].type,
        })
        .then((res) => {
          uni.stopPullDownRefresh();

          if (res && res.succeed) {
            let { pageIndex, pageSize, rows = [], total } = res.data || {};

            this.pageIndex = pageIndex;
            if (pageIndex > 1) {
              this.list = [...this.list, ...rows];
            } else {
              this.list = rows;
            }
            if (pageIndex != 1 && rows.length <= 0) {
              uni.showToast({
                icon: 'none',
                title: '已经没有更多数据啦！',
              });
            }
          }
        })
        .catch((e) => {
          uni.stopPullDownRefresh();
        });
    },
  },
  onPullDownRefresh() {
    this.fetchData(1);
  },
  onReachBottom() {
    this.fetchData(this.pageIndex + 1);
  },
  mounted() {
    this.fetchData(this.pageIndex);
  },
};
</script>

<style lang="stylus">
.message-page {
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
	.msg-list {
		margin-top: 32rpx;
		.tag {
			background-color: #3b71e8;
			font-size: 11PX;
			padding: 4rpx 16rpx;
			color: #fff;
			border-radius: 4rpx;
			display: inline-block;
			margin-right: 6rpx;
		}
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
	}
}
</style>
