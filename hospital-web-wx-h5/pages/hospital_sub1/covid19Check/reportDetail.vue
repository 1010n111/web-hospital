<template>
  <view class="page-content">
    <view style="padding: 180rpx" v-if="error || !reportDetail.id">
      <u-empty text="抱歉，暂无检测报告数据" mode="list"></u-empty>
    </view>

    <view class="card" v-else>
      <!-- 头像 -->
      <view class="avator">
        <u-image
          :showLoading="true"
          :src="reportDetail.imageUrl"
          errorIcon="account"
          shape="circle"
          width="250rpx"
          height="250rpx"
        ></u-image>
      </view>

      <!-- 详细条目 -->
      <view class="card-item" v-for="item in reportDetail.items" :key="item.id">
        <view class="card-item_title">{{ item.title || '-' }}</view>
        <view class="card-item_value">{{ item.value || '-' }}</view>
      </view>

      <u-line margin="30rpx 0"></u-line>

      <!-- 检测结果 -->
      <view
        class="report-status"
        :style="
          '阴性' == reportDetail.status
            ? 'color: green'
            : '阳性' == reportDetail.status
            ? 'color: red'
            : ''
        "
      >
        {{ reportDetail.status || '-' }}
      </view>

      <!-- 检测机构 -->
      <view
        class="card-item"
        v-for="item in reportDetail.organization"
        :key="item.id"
      >
        <view class="card-item_title">{{ item.title || '-' }}</view>
        <view class="card-item_value">{{ item.value || '-' }}</view>
      </view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      error: false,
      reportDetail: {
        // status: '阴性',
        // items: [
        //   {
        //     id: 'name',
        //     title: '姓名',
        //     value: '张三',
        //   },
        //   {
        //     id: 'cardId',
        //     title: '身份证',
        //     value: '44444444444444',
        //   },
        //   {
        //     id: 'time',
        //     title: '采样时间',
        //     value: '2022-02-10 11:01',
        //   },
        //   {
        //     id: 'point',
        //     title: '采样点',
        //     value: '深圳市南山区科技园采样点',
        //   },
        //   {
        //     id: 'adress',
        //     title: '采样地址',
        //     value: '深圳市南山区科技园',
        //   },
        //   {
        //     id: 'adress1',
        //     title: '居住地址',
        //     value: '深圳市南山区科技园12号楼',
        //   },
        //   {
        //     id: 'adress2',
        //     title: '试管条码',
        //     value: '1233333333333',
        //   },
        // ],
        // organization: [
        //   {
        //     id: 'name1',
        //     title: '核酸检测机构',
        //     value: '深圳市南山区科技园12号楼',
        //   },
        //   {
        //     id: 'time2',
        //     title: '核酸检测时间',
        //     value: '2022-02-10 11:01',
        //   },
        // ],
      },
    };
  },
  onLoad(option) {
    this.loadDetail(option.id);
  },
  methods: {
    loadDetail(id) {
      this.$u.api
        .covid19ReportDetail({ id })
        .then((res) => {
          if (res && res.succeed) {
            const result = res.data || {};
            // TODO:
            this.reportDetail = result;
            this.error = false;
          } else {
            this.error = true;
          }
        })
        .catch(() => {
          this.error = true;
        });
    },
  },
};
</script>

<style lang="stylus" scoped>
.page-content {
  min-height: 100%;
  padding 30rpx;
  // background: #ecf5ff;
}
.avator {
	display: flex;
  justify-content: center;
  align-items: center;
  margin: 30rpx 0;
}
.card {
  background: #fff;
  border-radius: 10rpx;
	padding: 30rpx;
	margin-bottom: 30rpx;
}
.card-item {
	display: flex;
	justify-content: space-between;
	padding: 10rpx 0;
}
.card-item_title {
	color: gray;
}
.report-status {
  font-size: 2em;
  font-weight: bold;
  text-align: center;
  padding: 20rpx 0;
}
</style>
