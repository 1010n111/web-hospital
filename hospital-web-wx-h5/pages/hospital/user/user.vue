<template>
  <view class="user-page">
    <view class="top-wrapper">
      <!-- #ifdef MP-WEIXIN  -->
      <view class="header">
        <view class="userInfoWrapper">
          <view class="userAvatar">
            <open-data type="userAvatarUrl" />
          </view>
          <view class="userNickNameWrapper">
            <view class="userNickName">
              <open-data type="userNickName" />
            </view>
            <view class="userId"
              >No. {{ vuex_user ? vuex_user.userId || '-' : '-' }}</view
            >
          </view>
        </view>
      </view>
      <!-- #endif -->

      <!-- #ifdef MP-ALIPAY-->
      <view class="header">
        <view class="userInfoWrapper">
          <view
            class="userAvatar"
            :style="{
              backgroundImage:
                'url(' + (aliappUserDetail.avatar || userDetail.avatar) + ')',
            }"
          >
          </view>
          <view class="userNickNameWrapper">
            <view class="userNickName">
              {{
                aliappUserDetail.userName
                  ? $handleName(aliappUserDetail.userName)
                  : userDetail && userDetail.nickname
                  ? $handleName(userDetail.nickname)
                  : '未知'
              }}
            </view>
            <view class="userId">No. {{ userDetail.id || '-' }}</view>
          </view>
        </view>
      </view>
      <!-- #endif -->

      <!-- #ifdef H5 -->
      <view class="header" v-if="userDetail">
        <view class="userInfoWrapper">
          <view
            class="userAvatar"
            :style="{ backgroundImage: 'url(' + userDetail.avatar + ')' }"
          >
          </view>
          <view class="userNickNameWrapper">
            <view class="userNickName">
              {{ userDetail.nickname }}
            </view>
            <view class="userId">No. {{ userDetail.id }}</view>
          </view>
        </view>
      </view>
      <!-- #endif -->

      <view class="funs-block">
        <view
          class="item-block"
          @click="
            gotoPage('/pages/hospital_sub1/OutpatientRecord/OutpatientRecord')
          "
        >
          <u-icon color="#3b71e8" name="order" :size="50"></u-icon>
          <view class="item-label">门诊清单</view>
        </view>
        <view
          class="item-block"
          @click="
            gotoPage('/pages/hospital/registerRecordList/registerRecordList')
          "
        >
          <u-icon color="#3b71e8" name="plus" :size="50"></u-icon>
          <view class="item-label">挂号记录</view>
        </view>
        <view
          class="item-block"
          @click="gotoPage('/pages/hospital_sub1/CheckReport/CheckReport')"
        >
          <u-icon color="#3b71e8" name="file-text" :size="50"></u-icon>
          <view class="item-label">检验结果</view>
        </view>
        <view
          class="item-block"
          @click="
            gotoPage('/pages/hospital_sub1/CheckReport/CheckReport?type=TEST')
          "
        >
          <u-icon color="#3b71e8" name="file-text" :size="50"></u-icon>
          <view class="item-label">检查结果</view>
        </view>
      </view>

      <view class="funs-wrapper">
        <view class="fun-wrapper" @click="gotoMyFollow">
          <view class="left-wrapper"
            ><view class="iconfont icon-zhuankeyisheng"></view
          ></view>
          <view class="middle-wrapper">我的关注</view>
          <view class="right-wrapper"
            ><u-icon name="arrow-right" size="28" color="#999999"></u-icon
          ></view>
        </view>
        <view class="fun-wrapper" @click="gotoPatientList">
          <view class="left-wrapper"
            ><view class="iconfont icon-renyuanxinxi"></view
          ></view>
          <view class="middle-wrapper">就诊人管理</view>
          <view class="right-wrapper"
            ><u-icon name="arrow-right" size="28" color="#999999"></u-icon
          ></view>
        </view>
        <view
          class="fun-wrapper"
          @click="
            gotoPage('/pages/hospital_sub1/hospitalLocation/hospitalLocation')
          "
        >
          <view class="left-wrapper"
            ><view class="iconfont icon-dituzuobiao"></view
          ></view>
          <view class="middle-wrapper">来院导航</view>
          <view class="right-wrapper"
            ><u-icon name="arrow-right" size="28" color="#999999"></u-icon
          ></view>
        </view>
        <view
          class="fun-wrapper"
          @click="
            gotoPage('/pages/hospital_sub1/questionPaperList/questionPaperList')
          "
        >
          <view class="left-wrapper"
            ><view class="iconfont icon-wendang"></view
          ></view>
          <view class="middle-wrapper">问卷调查</view>
          <view class="right-wrapper"
            ><u-icon name="arrow-right" size="28" color="#999999"></u-icon
          ></view>
        </view>
        <view class="fun-wrapper" @click="clearMemory">
          <view class="left-wrapper"
            ><u-icon name="trash" color="#333" size="30"></u-icon
          ></view>
          <view class="middle-wrapper">清除缓存</view>
          <view class="right-wrapper"></view>
        </view>
      </view>
    </view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      userDetail: null,
      //#ifdef MP-ALIPAY
      aliappUserDetail: {},
      //#endif
    };
  },
  methods: {
    clearMemory() {
      uni.showModal({
        title: '提示',
        content: '确定清除缓存吗？',
        success: (res) => {
          if (res.confirm) {
            this.$u.vuex('vuex_token', '');

            //#ifdef H5
            location.reload();
            //#endif

            //#ifdef MP-WEIXIN || MP-ALIPAY
            uni.reLaunch({ url: '/pages/hospital/home/home' });
            //#endif
          }
        },
      });
    },
    gotoPage(url) {
      if (!url) {
        return;
      }
      uni.navigateTo({
        url,
      });
    },
    fetchUserDetail() {
      this.$u.api.userDetail({}).then((res) => {
        if (res && res.succeed) {
          this.userDetail = res.data;
        }
      });
    },
    gotoRegisterRecordList() {
      uni.navigateTo({
        url: '/pages/hospital/registerRecordList/registerRecordList',
      });
    },
    gotoPatientList() {
      uni.navigateTo({
        url: '/pages/hospital/patientList/patientList',
      });
    },
    gotoMyFollow() {
      uni.navigateTo({
        url: '/pages/hospital_sub1/myFollow/myFollow',
      });
    },
  },
  mounted() {
    if (!this.userDetail) {
      this.fetchUserDetail();
    }
  },
  onShow() {
    //#ifdef MP-ALIPAY
    this.aliappUserDetail = { ...this.vuex_user_aliapp };
    //#endif
  },
};
</script>

<style lang="stylus">
.user-page {
	background-color: #fafafa;
	min-height: 100vh;
	.funs-wrapper {
		background-color: #fff;
		box-shadow: 0 0 16rpx 1rpx rgba(0, 0, 0, 0.04);
		margin-top: 40rpx;
		width: calc(100% - 64rpx);
		margin-left: 32rpx;
		.fun-wrapper {
			height: 90rpx;
			line-height: 90rpx;
			overflow: hidden;
			&:not(:last-child) {
				border-bottom: dashed 1px #ddd;
			}
			.left-wrapper {
				float: left;
				width: 80rpx;
				text-align: center;
				.iconfont {
					font-size: 14PX;
					font-weight: bold;
				}
			}
			.middle-wrapper {
				float: left;
				width: calc(100% - 80rpx - 100rpx);
			}
			.right-wrapper {
				float: left;
				width: 100rpx;
				text-align: center;
			}
		}

	}
	.funs-block {
		position: relative;
		z-index: 2;
		margin-top: -56rpx;
		background-color: #fff;
		width: calc(100% - 64rpx);
		margin-left: 32rpx;
		box-shadow: 0 0 16rpx 1rpx rgba(0, 0, 0, 0.1);
		padding: 32rpx 0;
		display: flex;
		.item-block {
			flex: 1;
			display: flex;
			flex-direction: column;
			justify-content: center;
			align-items: center;
			.item-label {
				margin-top: 16rpx;
				font-size: 14PX;
			}
		}
	}
	.header {
	  position: relative;
	  width: 750rpx;
	  padding: 32rpx;
	  padding-bottom: 80rpx;
	  box-sizing: border-box;
	  background: #3b71e8;
	  box-shadow: 0 0 8px 1px rgba(0, 0, 0, 0.04);
	  color: #fff;
	  z-index: 1;
	  .userInfoWrapper {
	    display: flex;
	    align-items: center;
	  }
	  .userNickNameWrapper {
	    display: flex;
	    flex-direction: column;
	  }
	  .userId {
	    font-size: 12PX;
	  }
	  .userAvatar {
	    width: 110rpx;
	    height: 110rpx;
	    border-radius: 100%;
	    overflow: hidden;
	    margin-right: 20rpx;
	    border: solid 3rpx #fff;
	    box-shadow: 0 0 16rpx 1rpx rgba(0, 0, 0, 0.1);

		background-size: cover;
	  }
	  .userNickName {
	    font-size: 16PX;
	    margin-bottom: 4rpx;
	    font-weight: bold;
	  }
	}
}
</style>
