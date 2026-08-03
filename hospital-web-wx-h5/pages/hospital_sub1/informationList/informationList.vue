<template>
  <view class="information-page">
    <view v-if="!list || list.length === 0" style="padding: 180rpx">
      <u-empty text="抱歉，暂无相关文章内容!" mode="list"></u-empty>
    </view>

    <view class="row" v-for="i in list" :key="i.id" @click="gotoDetail(i.id)">
      <view class="left" v-if="i.imageUrl">
        <image class="img" :src="i.imageUrl" />
      </view>
      <view class="right">
        <view class="title">{{ i.title }}</view>
        <view class="content">
          <mp-html :content="i.content" />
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
      typeId: null,
      pageIndex: 1,
      pageInit: false,
      list: [],
    };
  },
  methods: {
    gotoDetail(id) {
      uni.navigateTo({
        url:
          '/pages/hospital_sub1/informationDetail/informationDetail?id=' + id,
      });
    },
    fetchData(pageIndex) {
      if (!this.typeId) {
        return;
      }
      this.$u.api
        .informationList({
          pageIndex,
          typeId: this.typeId,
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
  onLoad(options) {
    // 1-最新文章；2-医院新闻；3-医疗保险；4-健康科普；5-就医指南
    let { typeId } = options || {};
    if (!typeId) {
      uni.showModal({
        title: '提示',
        content: '参数内容不能为空',
        showCancel: false,
        success() {
          uni.navigateBack({
            delta: 1,
          });
        },
      });
      return;
    }
    this.typeId = typeId;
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
    console.log(typeof this.typeId);
    //#ifdef H5
    // 1-最新文章；2-医院新闻；3-医疗保险；4-健康科普；5-就医指南
    if (this.typeId === '1') {
      document.getElementsByTagName('title')[0].innerText = '最新文章';
    } else if (this.typeId === '2') {
      document.getElementsByTagName('title')[0].innerText = '医院新闻';
    } else if (this.typeId === '3') {
      document.getElementsByTagName('title')[0].innerText = '医疗保险';
    } else if (this.typeId === '4') {
      document.getElementsByTagName('title')[0].innerText = '健康科普';
    } else if (this.typeId === '5') {
      document.getElementsByTagName('title')[0].innerText = '就诊指南';
    }
    //#endif

    //#ifdef MP-WEIXIN
    if (this.typeId === '1') {
      uni.setNavigationBarTitle({
        title: '最新文章',
      });
    } else if (this.typeId === '2') {
      uni.setNavigationBarTitle({
        title: '医院新闻',
      });
    } else if (this.typeId === '3') {
      uni.setNavigationBarTitle({
        title: '医疗保险',
      });
    } else if (this.typeId === '4') {
      uni.setNavigationBarTitle({
        title: '健康科普',
      });
    } else if (this.typeId === '5') {
      uni.setNavigationBarTitle({
        title: '就医指南',
      });
    }
    //#endif
  },
};
</script>

<style lang="stylus">
.information-page {
	position relative
	min-height 100vh
	background-color #fafafa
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
	.row {
		display flex
		padding 32rpx
		border-bottom solid 1rpx #ddd
		algin-items:center;
		just-content:space-between;
		.left {
			flex:0 0 180rpx;
			height 180rpx
			.img {
				width 180rpx
				height 180rpx
				border-radius 16rpx
			}
		}
		.right {
			flex 1
			overflow hidden
			margin-left 15rpx
			margin-right 15rpx
			height 180rpx
			.title {
				font-size 16px
				font-weight bold
				overflow: hidden;
				text-overflow:ellipsis;
				white-space: nowrap;
			}
			.content {
				margin-top 15rpx
				width 100%;
				font-size 14px
				overflow: hidden;
				line-height: 40rpx;
				height: 120rpx;
			}
		}
	}
}
</style>
