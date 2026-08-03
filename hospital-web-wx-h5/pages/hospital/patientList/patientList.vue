<template>
  <view class="patient-select-page">
    <view
      class="add-wrapper"
      @click="gotoPage('/pages/hospital/patientCreate/patientCreate')"
    >
      <u-icon name="plus-circle" color="#1AA18D" size="40"></u-icon>
      <view class="btn-label">&nbsp;新增就诊人</view>
    </view>

    <view v-if="list && list.length > 0" class="swipe-tip">
      向左滑动可修改、删除或设为默认
    </view>

    <view v-if="!list || list.length === 0" style="padding: 100rpx">
      <u-empty text="抱歉，暂无就诊人数据" mode="list"></u-empty>
    </view>

    <view class="u-swipe-action-wrapper">
      <u-swipe-action
        class="u-swipe-action-wrapper"
        :show="item.show == true"
        :index="index"
        v-for="(item, index) in list"
        :key="item.id"
        @click="click"
        @open="open"
        :options="item.isDefault == 1 ? options : defaultOptions"
      >
        <view class="item u-border-bottom">
          <image
            v-if="item.sex == 1"
            mode="aspectFill"
            src="/static/imgs/female.png"
          />
          <image
            v-if="item.sex == 0"
            mode="aspectFill"
            src="/static/imgs/male.png"
          />

          <!-- 此层wrap在此为必写的，否则可能会出现标题定位错误 -->
          <view class="title-wrap">
            <text class="title u-line-2">
              {{ $handleName(item.name) }}
              <i class="sex">{{ item.sex == 1 ? '女' : '男' }}</i>
              <i v-if="item.isDefault == 1" class="default">默认</i>
            </text>
            <text class="title u-line-2 cardNo">
              {{ '证件号码:' + $handleCardNo(item.cardNo) }}
            </text>
            <text class="title u-line-2 cardNo">
              {{ ' 手机号码:' + $handleMobile(item.mobile) }}
            </text>
          </view>
        </view>
      </u-swipe-action>
    </view>
  </view>
</template>

<script>
import { reportCmPV_YL } from '../../../utils/cloudMonitorHelper';
const monitor = require('../../../utils/alipayLogger.js');
export default {
  data() {
    return {
      pageIndex: 1,
      pageInit: false,
      list: [],
      needRefresh: false,
      show: false,
      options: [
        {
          text: '编辑',
          style: {
            backgroundColor: '#007aff',
          },
        },

        {
          text: '删除',
          style: {
            backgroundColor: '#dd524d',
          },
        },
      ],
      defaultOptions: [
        {
          text: '编辑',
          style: {
            backgroundColor: '#007aff',
          },
        },

        {
          text: '删除',
          style: {
            backgroundColor: '#dd524d',
          },
        },
        {
          text: '设为默认',
          style: {
            backgroundColor: '#1AA18D',
          },
        },
      ],
    };
  },
  methods: {
    click(index, index1) {
      console.log(index, index1);
      const paint = this.list[index];
      //收藏
      if (index1 == 0) {
        this.gotoUpdate(paint.id);
      }
      //删除
      if (index1 == 1) {
        this.deletePatient(paint.id);
      }
      //设为默认
      if (index1 == 2) {
        this.setDefaultPatient(paint);
      }
    },
    open(index) {
      this.list[index].show = true;
      this.list.map((val, idx) => {
        if (index != idx) this.list[idx].show = false;
      });
    },
    deletePatient(patientId) {
      uni.showModal({
        title: '提示',
        content: '确认删除该就诊人信息吗？',
        confirmText: '删除',
        success: (bres) => {
          if (bres.confirm) {
            // 执行删除
            this.$u.api
              .patientDelete({
                id: patientId,
              })
              .then((res) => {
                if (res && res.succeed) {
                  uni.showModal({
                    title: '提示',
                    content: '就诊人信息删除成功',
                    showCancel: false,
                    success: () => {
                      this.fetchData(1);
                    },
                  });
                }
              });
          }
        },
      });
    },
    setDefaultPatient(patient) {
      if (!patient || patient.isDefault == 1) {
        return;
      }
      uni.showModal({
        title: '提示',
        content: '确认将该就诊人设为默认吗？',
        confirmText: '确定',
        success: (bres) => {
          if (bres.confirm) {
            this.$u.api
              .patientDetail({
                id: patient.id,
              })
              .then((detailRes) => {
                if (!detailRes || !detailRes.succeed) {
                  let { codeMsg } = detailRes || {};
                  uni.showModal({
                    title: '提示',
                    content: codeMsg || '获取就诊人信息失败！',
                    showCancel: false,
                    confirmText: '知道了',
                  });
                  return;
                }
                let patientDetail = detailRes.data || {};
                return this.$u.api.patientUpdate({
                  id: patient.id,
                  name: patientDetail.name,
                  cardNo: patientDetail.cardNo,
                  mobile: patientDetail.mobile,
                  sex: patientDetail.sex,
                  maritalStatus: patientDetail.maritalStatus,
                  email: patientDetail.email,
                  address: patientDetail.address,
                  isDefault: 1,
                });
              })
              .then((res) => {
                if (!res) {
                  return;
                }
                if (res && res.succeed) {
                  uni.showModal({
                    title: '提示',
                    content: '默认就诊人设置成功',
                    showCancel: false,
                    confirmText: '知道了',
                    success: () => {
                      this.fetchData(1);
                    },
                  });
                } else {
                  let { codeMsg } = res || {};
                  uni.showModal({
                    title: '提示',
                    content: codeMsg || '默认就诊人设置失败！',
                    showCancel: false,
                    confirmText: '知道了',
                  });
                }
              })
              .catch(() => {
                uni.showModal({
                  title: '提示',
                  content: '默认就诊人设置失败！',
                  showCancel: false,
                  confirmText: '知道了',
                });
              });
          }
        },
      });
    },
    gotoUpdate(patientId) {
      this.needRefresh = true;
      uni.navigateTo({
        url: '/pages/hospital_sub1/patientUpdate/patientUpdate?id=' + patientId,
      });
    },
    gotoPage(url) {
      this.needRefresh = true;
      uni.navigateTo({ url });
    },
    fetchData(pageIndex) {
      this.$u.api
        .patientList({
          pageIndex,
        })
        .then((res) => {
          uni.stopPullDownRefresh();

          if (res && res.succeed) {
            let { pageIndex, pageSize, rows = [], total } = res.data || {};

            this.pageIndex = pageIndex;
            this.pageInit = true;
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
  onLoad(options) {
    reportCmPV_YL({ title: '在线建档', options });
    monitor.api({ api: '在线建档', success: true, c1: 'taSR_YL', time: 200 });
  },
  onShow() {
    if (!this.pageInit || this.needRefresh) {
      this.fetchData(1);
    }
  },
};
</script>

<style lang="stylus">
.patient-select-page {

	.empty-list {
		display flex height 750rpx width 100% justify-content enter align-items center flex-direction column color #666 font-size 14PX
	}

	.add-wrapper {
		display flex;
		flex-direction row;
		justify-content center;
		border: 1rpx dashed skyblue;
		height 100rpx;
		line-height 100rpx;
		background-color #EAFDFB;
		margin 10rpx 20rpx;
		border-radius 10rpx;
		color #1AA18D;

		.btn-label {
			margin-left 10rpx;
		}
	}

	.swipe-tip {
		margin 0 20rpx 10rpx;
		padding 12rpx 20rpx;
		border-radius 10rpx;
		background-color #EAFDFB;
		color #1AA18D;
		font-size 24rpx;
		line-height 36rpx;
	}
}

.u-swipe-action-wrapper {
	margin 10rpx 20rpx;

	.item {
		display: flex;
		padding: 20rpx;
		align-items: center margin 10rpx 20rpx;
	}

	image {
		width: 120rpx;
		flex: 0 0 120rpx;
		height: 120rpx;
		margin-right: 20rpx;
		border-radius: 12rpx;
	}

	.title {
		text-align: left;
		font-size: 28rpx;
		color: #1C1C1C;
		margin-top: 20rpx;
	}

	.sex {
		display inline-block;
		text-align: center;
		font-style normal;
		margin-left: 20rpx;
		font-size: 28rpx;
		color #000000;
	}

	.default {
		display inline-block;
		text-align: center;
		margin-left: 15rpx;
		font-size: 22rpx;
		font-style normal;
		background-color red;
		padding: 0 10rpx;
		color: #fff;
		border-radius: 10rpx;
	}

	.cardNo {
		color: #9A9A9A;
		font-size: 25rpx;
	}
}
</style>
