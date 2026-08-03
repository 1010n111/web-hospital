<!--
 * @ Author: StephenChen
 * @ Create Time: 2023-04-03 16:29:14
 * @ Modified by: StephenChen
 * @ Modified time: 2023-04-03 16:29:30
 * @ Description: 支付宝医保卡支付订单明细页面
 -->

<template>
  <div class="nhsamp-detail">
    <div class="nhsamp-detail__list" v-if="detail && detail.list">
      <div class="list-card" v-for="(i, index) in detail.list" :key="index">
        <div class="list-card__header">
          <div class="list-card__title">{{ i.itemTypeName }}</div>
          <!-- <div class="list-card__subtitle">单号：{{ i.billNo }}</div> -->
        </div>
        <div class="list-card__body">
          <div
            class="list-card__item"
            v-for="(j, jindex) in i.children"
            :key="jindex"
          >
            <u-cell-item
              hover-class="none"
              title="名称"
              :value="j.itemName"
              :arrow="false"
              :border-top="false"
              :border-bottom="false"
              :border-gap="false"
            />
            <u-cell-item
              hover-class="none"
              title="数量"
              :value="j.itemNum"
              :arrow="false"
              :border-top="false"
              :border-bottom="false"
              :border-gap="false"
            />
            <u-cell-item
              hover-class="none"
              title="单价"
              :value="`${(j.itemPrice || 0).toFixed(2)}元`"
              :arrow="false"
              :border-top="false"
              :border-bottom="false"
              :border-gap="false"
            />
            <u-cell-item
              hover-class="none"
              title="费用"
              :value="`${(j.itemTotalFee || 0).toFixed(2)}元`"
              :arrow="false"
              :border-top="false"
              :border-bottom="false"
              :border-gap="false"
              :value-style="{ color: '#3b71e8' }"
            />
          </div>
        </div>
        <!-- <div class="list-card__footer">
        <div class="list-card__footer-label">合计金额：</div>
        <div class="list-card__footer-price">￥{{ i.famt }}</div>
      </div> -->
      </div>
    </div>
    <div v-else style="padding: 180rpx">
      <u-empty text="抱歉，暂无数据" mode="list"></u-empty>
    </div>
  </div>
</template>

<script>
export default {
  data() {
    return {
      registerId: null,
      detail: null,
    };
  },
  onLoad(options) {
    const { registerId } = options || {};
    this.registerId = registerId;
  },
  onShow() {
    this.fetchData();
  },
  methods: {
    fetchData() {
      if (!this.registerId) {
        return;
      }
      this.$u.api
        .outpatientRecordDetail({
          registerId: this.registerId,
        })
        .then((res) => {
          if (res && res.succeed) {
            this.detail = res.data;
          } else {
            throw new Error(res.codeMsg);
          }
        })
        .catch((error) => {
          uni.showModal({
            title: '提示',
            content: (error || {}).message || '遇到意外错误，请重试',
            confirmText: '重试',
            success: (res) => {
              if (res.confirm) {
                this.fetchData();
              } else {
                uni.navigateBack({ delta: 1 });
              }
            },
          });
        });
    },
  },
};
</script>

<style lang="scss" scoped>
.nhsamp-detail__list {
  padding: 20rpx;

  .list-card {
    border: 1px #e6e6e6 solid;
    border-radius: 16rpx;

    .list-card__header {
      font-weight: bold;
      font-size: 30rpx;

      border-bottom: 1px #e6e6e6 solid;

      .list-card__title {
        padding: 30rpx 0;
      }
      .list-card__title::before {
        content: '';
        display: inline-block;
        width: 6rpx;
        height: 30rpx;
        background-color: #3b71e8;
        // border-radius: 3rpx;
        margin-right: 20rpx;
        vertical-align: middle;
      }
    }

    .list-card__body {
      padding: 20rpx 0;

      .list-card__item {
        /deep/ .u-cell {
          padding: 10rpx 30rpx;
        }
      }
    }
  }

  .list-card + .list-card {
    margin-top: 30rpx;
  }
}
</style>
