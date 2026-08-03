<template>
  <view class="main-doctor-page">
    <view
      class="doctor"
      v-for="d in list"
      :key="d.id"
      @click="gotoDoctorDetail(d.id)"
    >
      <view
        class="avator"
        :style="{ backgroundImage: 'url(' + d.imageUrl + ')' }"
      ></view>
      <view class="detail-wrapper">
        <view class="name">{{ d.doctorName }}</view>
        <view class="tag">{{ d.professionalTitle }}</view>
        <view class="des">
          <mp-html :content="d.introduction || '暂无介绍'" />
        </view>
      </view>
	  <!-- 是否特色的描述 -->
	  <!-- <u-tag text="特色专家"type="success" v-if="d.special == 1" class="tag"></u-tag> -->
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
      pageIndex: 1,
      pageInit: false,
      list: [],
    };
  },
  methods: {
    gotoDoctorDetail(doctorId) {
      uni.navigateTo({
        url: '/pages/hospital/doctorDetail/doctorDetail?doctorId=' + doctorId,
      });
    },
    fetchData(pageIndex) {
      this.$u.api
        .doctorList({
          pageIndex,
          departmentId: this.departmentId,
          special: 1,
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
  mounted() {
    if (!this.pageInit) {
      this.fetchData(this.pageIndex);
    }
  },
};
</script>

<style lang="stylus">
.main-doctor-page {
	padding-bottom 40rpx
	.doctor {
		width calc(100% - 32rpx)
		height 200rpx
		background-color #ffffff
		border-radius 16rpx
		margin-left 16rpx
		margin-top 16rpx
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		display flex
		padding 16rpx
		box-sizing border-box
		align-items center
		justify-content space-between

		.avator {
			width 140rpx
			height 170rpx
			border-radius 16rpx
			overflow hidden
			background-size cover
			background-repeat no-repeat
		}
		.detail-wrapper {
			flex 1
			height 100%;
			box-sizing border-box
			padding-left 16rpx
			overflow  hidden

			.name {
				font-size 16PX
			}
			.tag {
				font-size 14PX
				margin-top 8rpx
			}
			.des {
				font-size 14PX
				color #666666
				margin-top 8rpx

				display: -webkit-box;
				-webkit-box-orient: vertical;
				-webkit-line-clamp: 2;
				overflow: hidden;
			}
		}
		
		.tag{
			height: 25px
		}
	}

}
</style>
