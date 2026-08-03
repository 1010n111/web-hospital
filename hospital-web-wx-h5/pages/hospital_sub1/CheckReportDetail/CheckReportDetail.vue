<template>
  <view class="check-page">
    <view class="top-wrapper">
      <view class="title">{{ checkReportName || '' }}</view>
     <!-- <view class="ai-action" v-if="inspectId">
        <u-button
          type="primary"
          class="ai-analysis-button"
          shape="circle"
          :loading="aiAnalyzing"
          @click="analyzeReport"
          >AI分析</u-button
        >
      </view> -->
    </view>
    <view class="empty-list" v-if="!list || list.length === 0"
      >抱歉，暂无数据</view
    >
    <view class="detail-wrapper" v-if="list && list.length > 0">
      <view class="row-header">
        <view class="col w35">项目</view>
        <view class="col w20">结果</view>
        <view class="col w25">参考</view>
        <view class="col w20">单位</view>
      </view>
      <view
        class="row"
        v-for="(i, index) in list"
        :key="index"
        v-bind:class="{ down: i.tip == '↓', up: i.tip == '↑' }"
      >
        <view class="col w35">{{ i.itemName || '' }}</view>
        <view class="col w20">{{ i.result || '' }} {{ i.tip || '' }}</view>
        <view class="col w25">{{ i.refRange || '' }}</view>
        <view class="col w20">{{ i.unit || '' }}</view>
      </view>
    </view>

    <u-popup
      v-model="aiAnalysisShow"
      mode="center"
      width="86%"
      border-radius="12"
      :mask-close-able="true"
    >
      <view class="ai-analysis-popup">
        <view class="ai-analysis-title">AI分析</view>
        <view class="ai-analysis-tip">AI生成内容仅供参考，请以医生诊断为准</view>
        <view class="ai-analysis-body">
          <view>{{ aiAnalysisContent }}</view>
        </view>
        <view class="ai-analysis-footer">
          <view class="ai-analysis-confirm" @click="closeAiAnalysisPopup">确定</view>
        </view>
      </view>
    </u-popup>

    <mfrstre ref="mfrstre" barTitle="报告查询" />
  </view>
</template>

<script>
import mfrstre from '../../../components/mfrstre/mfrstre.vue';

export default {
  components: {
    mfrstre,
  },
  data() {
    return {
      inspectId: null,
      checkReportName: '',
      aiAnalyzing: false,
      aiAnalysisShow: false,
      aiAnalysisContent: '',

      list: [],
    };
  },
  methods: {
    fetchData() {
      if (!this.inspectId) {
        return;
      }
      this.$u.api
        .checkResultDetail({
          inspectId: this.inspectId,
        })
        .then((res) => {
          if (res && res.succeed) {
            this.list = res.data || [];

            // 收集森林能量
            this.$refs.mfrstre.collect('2');
          }
        });
    },
    getAiAnalysisContent(data) {
      if (typeof data === 'string') {
        return data;
      }
      if (data && typeof data === 'object') {
        let content = data.result || data.content || data.analysis || data.message;
        if (content) {
          return typeof content === 'string' ? content : JSON.stringify(content);
        }
        return JSON.stringify(data);
      }
      return '';
    },
    getAiAnalysisData(res) {
      if (res && typeof res === 'object' && Object.prototype.hasOwnProperty.call(res, 'data')) {
        return res.data;
      }
      return res;
    },
    isAiAnalysisSuccess(res, content) {
      if (res && res.succeed === false && !content) {
        return false;
      }
      return !!content || !!(res && (res.succeed || res.success || res.code === 0 || res.code === 200));
    },
    async analyzeReport() {
      if (!this.inspectId || this.aiAnalyzing) {
        return;
      }
      this.aiAnalyzing = true;
      uni.showLoading({ title: 'AI分析中...' });
      try {
        const res = await this.$u.api.analyzeResult({
          inspectId: this.inspectId,
          type: 'check_result',
        });
        const content = this.getAiAnalysisContent(this.getAiAnalysisData(res));
        if (this.isAiAnalysisSuccess(res, content)) {
          this.showAiAnalysisPopup(content || '暂无分析结果');
        } else {
          uni.showToast({
            icon: 'none',
            title: (res || {}).codeMsg || 'AI分析失败，请稍后再试',
          });
        }
      } catch (e) {
        uni.showToast({
          icon: 'none',
          title: 'AI分析失败，请稍后再试',
        });
      } finally {
        this.aiAnalyzing = false;
        uni.hideLoading();
      }
    },
    showAiAnalysisPopup(content) {
      this.aiAnalysisContent = content;
      this.aiAnalysisShow = true;
    },
    closeAiAnalysisPopup() {
      this.aiAnalysisShow = false;
    },
  },
  onLoad(options) {
    let { inspectId, checkReportName } = options || {};
    this.inspectId = inspectId;
    this.checkReportName = checkReportName;
  },
  mounted() {
    this.fetchData();
  },
};
</script>

<style lang="stylus">
.check-page {
	min-height: 100vh;
	background-color: #fafafa;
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
	.top-wrapper {
		display: flex;
		align-items: center;
		justify-content: space-between;
		background-color: #3b71e8;
		color: #fff;
		padding: 32rpx;
		.title {
			flex: 1;
			min-width: 0;
		}
		.ai-action {
			flex-shrink: 0;
			margin-left: 24rpx;
			width: 200rpx;
			padding: 8rpx;
			background-color: rgba(255, 255, 255, 0.18);
			border-radius: 48rpx;
			box-shadow: 0 8rpx 20rpx rgba(20, 48, 120, 0.18);
			.ai-analysis-button {
				width: 100%;
				height: 64rpx;
				line-height: 64rpx;
				font-size: 14PX;
				font-weight: bold;
			}
		}
	}
	.ai-analysis-popup {
		width: 86vw;
		max-width: 704rpx;
		background-color: #fff;
		border-radius: 12rpx;
		overflow: hidden;
		.ai-analysis-title {
			padding: 32rpx 32rpx 12rpx;
			color: #333;
			font-size: 14PX;
			font-weight: bold;
			text-align: center;
		}
		.ai-analysis-tip {
			padding: 0 32rpx 24rpx;
			color: #999;
			font-size: 12PX;
			line-height: 1.5;
			text-align: center;
			border-bottom: solid 1rpx #ddd;
		}
		.ai-analysis-body {
			max-height: 70vh;
			padding: 32rpx;
			box-sizing: border-box;
			overflow-y: scroll;
			color: #333;
			font-size: 30rpx;
			line-height: 1.8;
			text-align: left;
			white-space: pre-wrap;
		}
		.ai-analysis-footer {
			padding: 0 32rpx 32rpx;
			.ai-analysis-confirm {
				background-color: #3b71e8;
				color: #fff;
				font-size: 14PX;
				text-align: center;
				border-radius: 4rpx;
				padding: 18rpx 0;
			}
		}
	}
	.detail-wrapper {
		overflow: hidden;
		background-color: #fff;
		.w35 {
			width: 35%;
		}
		.w25 {
			width: 25%;
		}
		.w20 {
			width: 20%;
		}
		.row-header {
			border-bottom: solid 2rpx #ddd;
			font-size: 12PX;
			font-weight: bold;
			overflow: hidden;
			padding: 32rpx 0;
			color: #666;
			.col {
				float: left;
				text-align: center;
			}
		}
		.row {
			border-bottom: dashed 2rpx #ddd;
			overflow: hidden;
			padding: 32rpx 0;
			color: #666;
			.col {
				float: left;
				text-align: center;
			}

		}

		.up {
			color: #fa3534;
		}
		.down {
			color: #ff9900;
		}
	}
}
</style>
