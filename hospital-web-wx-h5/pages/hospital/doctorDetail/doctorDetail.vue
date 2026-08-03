<template>
  <view class="doctor-detail-page">
    <view class="doctor" v-if="detail">
      <view
        class="avator"
        :style="{ backgroundImage: 'url(' + detail.imageUrl + ')' }"
      ></view>
      <view class="detail-wrapper">
        <view class="name">{{ detail.doctorName }}</view>
        <view class="tag">{{ detail.sex === 1 ? '女' : '男' }}</view>
        <view class="tag">{{ detail.professionalTitle }}</view>
        <view class="more-line">
          <view class="label">科室</view>
          <view class="des">{{ detail.deptName || '-' }}</view>
        </view>
        <view class="more-line">
          <view class="label">从业时间</view>
          <view class="des">{{ detail.workDate }}</view>
        </view>
        <view class="more-line">
          <view class="label">专长</view>
          <view class="des">{{ detail.speciality }}</view>
        </view>
        <view class="more-line">
          <view class="label">简介</view>
          <view class="des">
            <mp-html :content="detail.introduction || '暂无简介'" />
          </view>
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
      doctorId: null,
      detail: null,
    };
  },
  methods: {
    fetchData() {
      if (!this.doctorId) {
        return;
      }
      this.$u.api
        .doctorDetail({
          id: this.doctorId,
        })
        .then((res) => {
          if (res && res.succeed) {
            this.detail = res.data;
          }
        });
    },
  },
  onLoad(options) {
    let { doctorId } = options || {};
    if (!doctorId) {
      uni.showModal({
        title: '提示',
        content: '医生ID参数不能为空',
        showCancel: false,
        success() {
          uni.navigateBack({
            delta: 1,
          });
        },
      });
      return;
    }
    this.doctorId = doctorId;

    this.fetchData();
  },
};
</script>

<style lang="stylus">
.doctor-detail-page {
	padding-bottom 40rpx
	.doctor {
		width calc(100% - 32rpx)
		background-color #ffffff
		border-radius 16rpx
		margin-left 16rpx
		margin-top 16rpx
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		display flex
		padding 16rpx
		box-sizing border-box
		.avator {
			width 140rpx
			height 170rpx
			border-radius 16rpx
			overflow hidden
			background-size cover
		}
		.detail-wrapper {
			flex 1
			width calc(100% - 140rpx)
			box-sizing border-box
			padding-left 16rpx
			.name {
				font-size 16PX
			}
			.tag {
				font-size 14PX
				margin-top 8rpx
			}

		}
		.more-line {
			margin-top 32rpx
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
