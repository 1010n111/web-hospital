<template>
  <view class="mfrstre-wrapper">
    <!-- 能量标签 -->

    <!-- #ifdef MP-ALIPAY -->
    <view
      v-if="mfrstre && showBar"
      class="mfrstre-tips"
      @click="showStrategy = true"
    >
      <u-image
        width="40rpx"
        height="40rpx"
        src="/static/imgs/mfrstre_ball.png"
      />
      <text class="mfrstre-tips__text">
        {{ barTitle + '预计得蚂蚁森林能量' }}
        <text class="mfrstre-tips__energy">277g</text>
      </text>
      <u-icon name="error-circle"></u-icon>
    </view>
    <!-- #endif -->

    <!-- 能量攻略 -->
    <u-modal
      v-model="showStrategy"
      width="80%"
      confirm-text="知道了"
      :show-title="false"
      :mask-close-able="true"
    >
      <view class="strategy-popup">
        <view class="strategy-popup__cover">
          <u-image
            width="80%"
            mode="widthFix"
            src="/static/imgs/mfrstre_dialog.png"
          />
        </view>
        <view class="strategy-popup__title">预约挂号、查报告得绿色能量</view>
        <view class="strategy-popup__content">
          <view
            class="strategy-popup__item"
            v-for="(item, index) in strategy"
            :key="index"
          >
            <text class="item-point">•</text>
            <text class="item-text">{{ item }}</text>
          </view>
        </view>
      </view>
    </u-modal>

    <!-- 能量提示 -->
    <u-toast ref="uToast" />
  </view>
</template>

<script>
import { alipayAuth } from '../../utils/alipayAuth';

export default {
  props: {
    barTitle: {
      default: '预约挂号',
    },
    showBar: {
      default: false,
    },
  },
  data() {
    return {
      mfrstre: getApp().globalData.mfrstre || false,

      showStrategy: false,
      strategy: [
        `完成预约挂号，得绿色能量 277g/笔，每月上限5笔（取消挂号失效）`,
        `完成报告查询，得绿色能量 2g/笔，每月上限10次`,
        `得到的绿色能量可以前往【蚂蚁森林】用来种树，改善我们的环境`,
      ],
      strategyPopupBtn: {
        color: 'red',
        width: '100%',
      },
    };
  },
  methods: {
    // scene: 1-预约挂号， 2-报告查询
    // outerNo: 业务id
    collect(scene, outerNo) {
      return new Promise(async (resolve) => {
        if (!this.mfrstre) return resolve();

        //#ifdef MP-ALIPAY
        this.$u.api
          .alipayEnergyCollect({ scene: scene || '1', outerNo: outerNo || '' })
          .then((res) => {
            if (res && res.succeed && (res.data || {}).success) {
              this.showToast((res.data || {}).totalEnergy).then(() =>
                resolve(res),
              );
            } else {
              resolve(res);
            }
          })
          .catch(() => resolve());
        //#endif

        //#ifndef MP-ALIPAY
        resolve();
        //#endif
      });
    },
    // 蚂蚁森林能量授权
    mfrstreAuth() {
      return new Promise(async (resolve) => {
        if (!this.mfrstre) return resolve();

        //#ifdef MP-ALIPAY
        try {
          let scopes = ['mfrstre']; // 蚂蚁能量
          await alipayAuth(this, scopes);
          // uni.showToast({ icon: 'none', title: '蚂蚁能量授权成功' });
          resolve();
        } catch (error) {
          uni.showToast({ icon: 'none', title: '蚂蚁能量授权失败' });
          resolve();
        }
        //#endif

        //#ifndef MP-ALIPAY
        resolve();
        //#endif
      });
    },
    showToast(energy) {
      return new Promise((resolve) => {
        if (!this.mfrstre) return resolve();

        //#ifdef MP-ALIPAY
        this.$refs.uToast.show({
          title: `本次${this.barTitle}得绿色能量${energy}g`,
          iconUrl: '/static/imgs/mfrstre_ball.png',
          iconSize: 40,
          callback: resolve,
        });
        //#endif

        //#ifndef MP-ALIPAY
        resolve();
        //#endif
      });
    },
  },
};
</script>

<style lang="stylus" scoped>
.mfrstre-wrapper {
  .mfrstre-tips {
    display: flex;
    justify-content: center;
    align-items: center;

    padding: 20rpx 0;

    .mfrstre-tips__text {
      margin-left: 10rpx;
      margin-right: 8rpx;
    }

    .mfrstre-tips__energy {
      margin-left: 10rpx;
      font-weight: bold;
      color: #0f8c00;
    }
  }

  /deep/ .u-mode-center-box {
    overflow: visible !important;

    .u-drawer__scroll-view {
      overflow: visible !important;

      .u-model {
        overflow: visible !important;
        border-radius: 16rpx;
      }
    }
  }

  .strategy-popup {
    display: flex;
    flex-direction: column;
    align-items: center;

    .strategy-popup__cover {
      position: absolute;
      top: -110rpx;

      display: flex;
      justify-content: center;
    }

    .strategy-popup__title {
      font-weight: bold;
      font-size: 1.2em;
      text-align: center;
      padding: 20rpx;

      margin-top: 180rpx;
    }

    .strategy-popup__content {
      padding: 0 40rpx;
      margin-bottom: 20rpx;
      color: #666666;
      line-height: 1.5em;
      font-size: 0.9em;

      .strategy-popup__item {
        display: flex;
        .item-point {
          margin-right: 10rpx;
        }
        .item-text {
          flex: 1;
        }
      }
      .strategy-popup__item + .strategy-popup__item {
        margin-top: 20rpx;
      }
    }
  }

  /deep/ .u-icon-wrap {
    margin-right: 20rpx;
  }

  /deep/ .u-position-center {
    width: 68%;
  }
}
</style>
