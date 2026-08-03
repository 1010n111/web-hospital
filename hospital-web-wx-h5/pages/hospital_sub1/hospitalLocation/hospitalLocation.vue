<template>
  <view class="location-page">
    <template v-if="pageInit">
      <map
        style="width: 100vw; height: 100vh"
        :latitude="latitude"
        :longitude="longitude"
        :markers="markers"
      ></map>
      <view class="footer">
        <!-- #ifdef MP-WEIXIN || MP-ALIPAY-->
        <view class="footer_address" style="margin-bottom: 85rpx">{{
          '医院地址：' + address
        }}</view>
        <!-- #endif -->

        <!-- #ifndef MP-WEIXIN || MP-ALIPAY-->
        <view class="footer_address">{{ '医院地址：' + address }}</view>
        <view class="btn" @click="goto">立即导航</view>
        <!-- #endif -->
      </view>
    </template>
    <view v-else class="page-loading">数据加载中...</view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      pageInit: false,

      latitude: 39.909,
      longitude: 116.39742,
      address: '',
      name: '医院',
      markers: [
        {
          id: 2,
          latitude: 39.909,
          longitude: 116.39742,
          title: 'hhhhhh',
        },
      ],
    };
  },
  methods: {
    goto() {
      window.open(
        `https://apis.map.qq.com/uri/v1/routeplan?type=drive&to=${this.name}&tocoord=${this.latitude},${this.longitude}&policy=1&referer=${this.name}`,
      );
    },
    fetchData() {
      this.$u.api
        .hospitalDetail({})
        .then((res) => {
          if (res && res.succeed && res.data) {
            let { longitude, latitude, address, name } = res.data;

            this.latitude = latitude;
            this.longitude = longitude;
            this.address = address;
            this.name = name;
            this.markers[0] = {
              id: 2,
              latitude: latitude,
              longitude: longitude,
              title: name,
            };

            this.pageInit = true;
          } else {
            uni.showModal({
              title: '提示',
              content: '获取详情信息失败，请重试！',
              showCancel: false,
              success: () => {
                uni.navigateBack({
                  delta: 1,
                });
              },
            });
          }
        })
        .catch((e) => {
          uni.showModal({
            title: '提示',
            content: '获取详情信息失败，请重试！',
            showCancel: false,
            success: () => {
              uni.navigateBack({
                delta: 1,
              });
            },
          });
        });
    },
  },
  mounted() {
    if (!this.pageInit) {
      this.fetchData();
    }
  },
};
</script>

<style lang="stylus">
.location-page {
	width: 100%;
	height: 100%;
	min-height: 100vh;
	position: relative;
	.page-loading {
		height: 750rpx;
		text-align: center;
		line-height: 750rpx;
	}
	.footer {
		position: fixed;
		bottom: 0;
		width: 100vw;
	}
	.footer_address {
		font-size: 1.2em;
		padding: 0.5em
		font-weight: bold;
	}
	.btn {
		line-height: 110rpx;
		background-color: #3b71e8;
		text-align: center;
		font-weight: bold;
		font-size: 16PX;
		color: #fff;
	}
}
</style>
