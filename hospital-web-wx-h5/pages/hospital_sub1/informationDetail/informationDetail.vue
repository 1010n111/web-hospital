<template>
  <view class="detail-page">
    <view class="title">{{ title }}</view>
    <view class="content"> <mp-html :content="content" /></view>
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
      title: '',
      content: '',
      id: null,
    };
  },
  methods: {
    fetchData() {
      if (!this.id) {
        return;
      }
      this.$u.api
        .informationDetail({
          id: this.id,
        })
        .then((res) => {
          if (res && res.succeed) {
            let { title, content } = res.data || {};
            this.title = title;
            this.content = content;
          }
        });
    },
  },
  onLoad(options) {
    let { id } = options || {};
    if (!id) {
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
    this.id = id;
  },
  mounted() {
    this.fetchData();
  },
};
</script>

<style lang="stylus">
.detail-page {
	background-color #fff
	padding 32rpx
	.title {
		font-size 16PX
		margin-bottom 32rpx
		font-weight bold
		text-align center
	}
	.content {
		font-size 14PX
		text-align center
	}
}
</style>
