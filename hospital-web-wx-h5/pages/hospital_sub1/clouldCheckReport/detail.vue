<!--
 * @ Author: StephenChen
 * @ Create Time: 2022-06-02 22:34:32
 * @ Modified by: StephenChen
 * @ Modified time: 2022-06-02 22:36:54
 * @ Description: 报告详情
 -->

<template>
  <view class="page-content">
    <view v-if="error" style="padding: 180rpx">
      <u-empty text="抱歉，暂无检测报告数据" mode="list" />
    </view>
    <view v-else>
      <web-view :src="reportDetailUrl" />
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      error: false,
      reportDetailUrl: null,
    };
  },
  onLoad(option) {
    this.loadDetail(option.id);
  },
  methods: {
    loadDetail(id) {
      this.$u.api
        .clouldCheckReportDetail({ studyInsUID: id })
        .then((res) => {
          if (res && res.succeed && res.data && res.data.length) {
            this.error = false;
            let url = res.data || '';
            if (url.endsWith('Id=null')) {
              url = url.replace(/Id=null$/, `Id=${id}`);
            }
            this.reportDetailUrl = url;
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
}
</style>
