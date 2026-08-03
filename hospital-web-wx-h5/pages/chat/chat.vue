<template>
  <view class="container">
    <view class="ai-report-disclaimer">
      <view class="ai-report-disclaimer__header">
        <text class="ai-report-disclaimer__icon">!</text>
        <text class="ai-report-disclaimer__title">AI报告提示</text>
      </view>
      <text class="ai-report-disclaimer__text"
        >本报告分析由AI生成，仅供参考，不作为诊断依据；</text
      >
      <text class="ai-report-disclaimer__text"
        >具体解读请以医生意见为准。</text
      >
    </view>
    <scroll-view
      :scroll-into-view="scrollIntoView"
      scroll-y="true"
      class="msg-list"
      :enable-flex="true"
    >
      <uni-ai-msg
        ref="msg"
        :msg="{
          isAi: true,
          // 消息内容
          content: '您好，我是您的智能AI小助手，很高兴为您服务!',
          // 消息创建时间
          create_time: Date.now(),
        }"
      ></uni-ai-msg>
      <uni-ai-msg
        ref="msg"
        v-for="(msg, index) in msgList"
        :key="index"
        :msg="msg"
        @changeAnswer="changeAnswer"
        :show-cursor="
          index == msgList.length - 1 &&
          msgList.length % 2 === 0 &&
          streamingResponse
        "
        :isLastMsg="index == msgList.length - 1"
      ></uni-ai-msg>
      <!-- <template>
				<view v-if="requestState == -100" class="retries-box">
					<text>消息发送失败</text>
					<uni-icons @click="send" color="#d22" type="refresh-filled" class="retries-icon"></uni-icons>
				</view>
				<view class="tip-ai-ing" v-else-if="msgList.length">
					<text>AI正在思考中...</text>
				</view>
			</template> -->
      <!-- <view v-if="adpid" class="open-ad-btn-box"> -->
      <!-- 	<text style="color: red;">
					默认不启用广告组件(被注释)，如需使用，请"去掉注释"(“重新运行”后生效)
					位置：/pages/chat/chat.vue 第30行，或全局搜索 uni-ad-rewarded-video
				</text> -->
      <!-- <uni-ad-rewarded-video v-show="insufficientScore" :adpid="adpid" @onAdClose="onAdClose"></uni-ad-rewarded-video> -->
      <!-- </view> -->
      <view
        @click="closeSseChannel"
        class="stop-responding"
        v-if="streamingResponse"
        >停止响应</view
      >
      <view id="last-msg-item" style="height: 1px"></view>
    </scroll-view>
    <!-- <view>
			<u-button size='mini'>返回首页</u-button>
			<u-button size='mini' style="margin-left: 20upx;">返回上一页</u-button>
		</view> -->
    <view class="foot-box" :style="{ 'padding-bottom': footBoxPaddingBottom }">
      <view class="foot-box__bg"></view>
      <view class="foot-box-content">
        <view class="textarea-box">
          <textarea
            v-model="content"
            :cursor-spacing="15"
            class="textarea"
            placeholder="发送消息"
            :maxlength="-1"
            :adjust-position="false"
            :disable-default-padding="false"
            placeholder-class="input-placeholder"
            :auto-height="true"
          ></textarea>
        </view>
        <view
          class="send-btn-box"
          :title="
            msgList.length && msgList.length % 2 !== 0
              ? '正在回复中不能发送'
              : ''
          "
        >
          <image
            class="send-icon"
            src="../../static/ai-micro/chat_send.png"
            @click="beforeSend"
          ></image>
        </view>
      </view>
    </view>
  </view>
</template>

<script>
// 导入 将多个字消息文本，分割成单个字 分批插入到最末尾的消息中 的类
import SliceMsgToLastMsg from './SliceMsgToLastMsg.js'

// 添加安全的存储访问方法
const safeStorage = {
  get(key) {
    try {
      return uni.getStorageSync(key)
    } catch (e) {
      console.warn('Storage access failed:', e)
      return null
    }
  },
  set(key, value) {
    try {
      uni.setStorageSync(key, value)
      return true
    } catch (e) {
      console.warn('Storage write failed:', e)
      return false
    }
  },
}

// 收集所有执行云对象的任务列表
let uniCoTaskList = []
// 定义终止并清空 云对象的任务列表中所有 任务的方法
uniCoTaskList.clear = function () {
  // 执行数组内的所有任务
  uniCoTaskList.forEach((task) => task.abort())
  // 清空数组
  uniCoTaskList.slice(0, uniCoTaskList.length)
}

// 初始化sse通道
let sseChannel = false

// 键盘的shift键是否被按下
let shiftKeyPressed = false

export default {
  data() {
    return {
      // 使聊天窗口滚动到指定元素id的值
      scrollIntoView: '',
      // 消息列表数据
      msgList: [],
      // 通讯请求状态
      requestState: 0, //0发送中 100发送成功 -100发送失败
      // 输入框的消息内容
      content: '',
      // 当前屏幕是否为宽屏
      isWidescreen: false,
      llmModel: false,
      keyboardHeight: 0,
      inputDisabled: false,
      streamingResponse: false,
      ws: null,
      bizType: undefined,
      bizId: undefined,
    }
  },
  computed: {
    // 输入框是否禁用
    inputBoxDisabled() {
      return this.inputDisabled || this.streamingResponse
    },
    footBoxPaddingBottom() {
      return this.keyboardHeight ? this.keyboardHeight + 'px' : '10px'
    },
  },
  // 监听msgList变化，将其存储到本地缓存中
  watch: {
    msgList: {
      handler(newVal) {
        // 使用安全的存储访问方法
        try {
          safeStorage.set('chatHistory', JSON.stringify(newVal))
        } catch (e) {
          console.warn('Failed to save chat history:', e)
        }
      },
      // 深度监听msgList变化
      deep: true,
    },
    llmModel(llmModel) {
      let title = 'uni-ai-chat'
      if (llmModel) {
        title += ` (${llmModel})`
      }
      // uni.setNavigationBarTitle({title})
      // #ifdef H5
      if (this.isWidescreen) {
        document.querySelector('.header').innerText = title
      }
      // #endif
      uni.setStorage({
        key: 'uni-ai-chat-llmModel',
        data: llmModel,
      })
    },
  },
  beforeMount() {
    // #ifdef H5
    // 监听屏幕宽度变化，判断是否为宽屏 并设置isWidescreen的值
    uni.createMediaQueryObserver(this).observe(
      {
        minWidth: 650,
      },
      (matches) => {
        this.isWidescreen = matches
      }
    )
    // #endif
  },
  async mounted() {
    // 使用 try-catch 包装存储操作
    this.$u.api.userDetail({}).then((res) => {
      if (res && res.succeed) {
        uni.setStorageSync('avatar', res.data.avatar)
      }
    })
    const { type, bizId, inspectName } = this.$route.query
    try {
      // 使用安全的存储访问方法
      const savedMsgs = safeStorage.get('chatHistory')
      if (savedMsgs) {
        try {
          this.msgList = JSON.parse(savedMsgs)
          this.msgList.forEach((item) => {
            if (item.isAi === true && item.content === '') {
              // 为符合条件的元素的 content 属性赋值
              item.content = '已停止响应!'
            }
          })
        } catch (e) {
          console.warn('Failed to parse chat history:', e)
          this.msgList = []
        }
      }
    } catch (e) {
      console.warn('Failed to load chat history:', e)
      this.msgList = []
    }

    // 获得之前设置的llmModel
    try {
      this.llmModel = uni.getStorageSync('uni-ai-chat-llmModel') || false
    } catch (e) {
      console.warn('Failed to load llm model:', e)
      this.llmModel = false
    }

    // 如果上一次对话中 最后一条消息ai未回复。则一启动就自动重发。
    // let length = this.msgList.length
    // if (length) {
    // 	let lastMsg = this.msgList[length - 1]
    // 	if (!lastMsg.isAi) {
    // 		this.send()
    // 	}
    // }
    // 判断来源1 首页 2列表
    if (type == 2 && bizId) {
      this.msgList.push({
        // 标记为非人工智能机器人，即：为用户发送的消息
        isAi: false,
        type: true,
        bizId: bizId,
        // 消息内容
        content: inspectName,
        // 消息创建时间
        create_time: Date.now(),
      })
      this.send()
    }

    // 在dom渲染完毕后 使聊天窗口滚动到最后一条消息
    this.$nextTick(() => {
      this.showLastMsg()
    })

    // #ifdef H5
    //获得消息输入框对象
    let adjunctKeydown = false
    const textareaDom = document.querySelector('.textarea-box textarea')
    if (textareaDom) {
      //键盘按下时
      textareaDom.onkeydown = (e) => {
        // console.log('onkeydown', e.keyCode)
        if ([16, 17, 18, 93].includes(e.keyCode)) {
          //按下了shift ctrl alt windows键
          adjunctKeydown = true
        }
        if (e.keyCode == 13 && !adjunctKeydown) {
          e.preventDefault()
          // 执行发送
          setTimeout(() => {
            this.beforeSend()
          }, 300)
        }
      }
      textareaDom.onkeyup = (e) => {
        //松开adjunct键
        if ([16, 17, 18, 93].includes(e.keyCode)) {
          adjunctKeydown = false
        }
      }

      // 可视窗口高
      let initialInnerHeight = window.innerHeight
      if (uni.getSystemInfoSync().platform == 'ios') {
        textareaDom.addEventListener('focus', () => {
          let interval = setInterval(function () {
            if (window.innerHeight !== initialInnerHeight) {
              clearInterval(interval)
              // 触发相应的回调函数
              document.querySelector('.container').style.height =
                window.innerHeight + 'px'
              window.scrollTo(0, 0)
              this.showLastMsg()
            }
          }, 1)
        })
        textareaDom.addEventListener('blur', () => {
          document.querySelector('.container').style.height =
            initialInnerHeight + 'px'
        })
      } else {
        window.addEventListener('resize', (e) => {
          this.showLastMsg()
        })
      }
    }
    // #endif

    // #ifndef H5
    uni.onKeyboardHeightChange((e) => {
      this.keyboardHeight = e.height
      // 在dom渲染完毕后 使聊天窗口滚动到最后一条消息
      this.$nextTick(() => {
        this.showLastMsg()
      })
    })
    // #endif
  },
  methods: {
    // 更新最后一条消息
    updateLastMsg(param) {
      let length = this.msgList.length
      if (length === 0) {
        return
      }
      let lastMsg = this.msgList[length - 1]

      // 如果param是函数，则将最后一条消息作为参数传入该函数
      if (typeof param == 'function') {
        let callback = param
        callback(lastMsg)
      } else {
        // 否则，将参数解构为data和cover两个变量
        const [data, cover = false] = arguments
        if (cover) {
          lastMsg = data
        } else {
          lastMsg = Object.assign(lastMsg, data)
        }
      }
      this.msgList.splice(length - 1, 1, lastMsg)
    },
    // 换一个答案
    async changeAnswer() {
      // 如果问题还在回答中需要先关闭
      if (this.streamingResponse) {
        this.closeSseChannel()
      }
      //删除旧的回答
      this.msgList.pop()
      this.updateLastMsg({
        // 防止 偶发答案涉及敏感，重复回答时。提问内容 被卡掉无法重新问
        illegal: false,
      })
      // 多设备登录时其他设备看广告后点击重新回答，insufficientScore应当设置为 false
      this.insufficientScore = false
      this.send()
    },
    async beforeSend() {
      if (this.inputBoxDisabled) {
        return uni.showToast({
          title: 'ai正在回复中不能发送',
          icon: 'none',
        })
      }
      // 如果内容为空
      if (!this.content) {
        // 弹出提示框
        return uni.showToast({
          // 提示内容
          title: '内容不能为空',
          // 不显示图标
          icon: 'none',
        })
      }

      // 将用户输入的消息添加到消息列表中
      this.msgList.push({
        // 标记为非人工智能机器人，即：为用户发送的消息
        isAi: false,
        // 消息内容
        content: this.content,
        // 消息创建时间
        create_time: Date.now(),
      })

      // 展示最后一条消息
      this.showLastMsg()
      // dom加载完成后 清空文本内容
      this.$nextTick(() => {
        this.content = ''
      })
      this.send() // 发送消息
    },
    getLastUserMessage() {
      const reversedList = [...this.msgList].reverse()
      const lastUserMsg = reversedList.find((msg) => !msg.isAi)
      return lastUserMsg ? lastUserMsg.content : null
    },
    getLastUserId() {
      const reversedList = [...this.msgList].reverse()
      const lastUserMsg = reversedList.find((msg) => !msg.isAi)
      return lastUserMsg ? lastUserMsg.bizId : null
    },
    async send() {
      try {
        let that = this
        // 先发送消息获取会话ID
        const lastUserMessage = this.getLastUserMessage()
        const lastUserId = this.getLastUserId()
        this.requestState = 0
        console.log(lastUserMessage)
        this.msgList.forEach((item, index) => {
          if (item.content == lastUserMessage) {
            if (item.type === true) {
              that.bizType = 2
            } else {
              that.bizType = 1
            }
          }
          if (item.type === true) {
            console.log(
              `索引为 ${index} 的元素 type 为 true，内容是：${item.content}`
            )
          }
        })
        const response = await this.$u.api.deepseekinitstream({
          message: lastUserMessage,
          bizType: that.bizType,
          bizId: lastUserId,
        })
        if (!response.streamId) {
          throw new Error('初始化会话失败')
        }
        // 关闭之前的 SSE 连接
        if (sseChannel) {
          sseChannel.close()
          sseChannel = null
        }
        // 添加最新的AI消息到列表

        if (that.bizType == 1) {
          this.msgList.push({
            isAi: true,
            content: '',
            time: new Date().getTime(),
          })
        }
        if (that.bizType == 2) {
          this.msgList.push({
            isAi: true,
            type: true,
            content: '',
            time: new Date().getTime(),
          })
        }
        const token = encodeURIComponent(this.$store.state.vuex_token)
        // 使用 EventSource 建立 SSE 连接
        const baseUrl = `${window.location.protocol}//${window.location.host}`
        const url = `${baseUrl}/api/deepseek/stream/?token=${token}&streamId=${response.streamId}`
        const source = new EventSource(url)
        sseChannel = source // 保存当前的 SSE 连接
        this.streamingResponse = true

        // 设置连接超时处理
        const connectionTimeout = setTimeout(() => {
          if (source.readyState === EventSource.CONNECTING) {
            source.close()
            this.streamingResponse = false
            this.requestState = -100
            // 只在非主动关闭时显示提示
            if (this.requestState !== 100) {
              uni.showToast({
                title: '连接超时，请重试',
                icon: 'none',
              })
            }
          }
        }, 60000) // 增加到60秒连接超时

        source.onmessage = (event) => {
          // 清除连接超时计时器
          clearTimeout(connectionTimeout)
          try {
            // 添加调试日志
            //	console.log('Received SSE message:', event.data);

            const data = JSON.parse(event.data)
            // 处理完成标记
            if (data.done) {
              this.streamingResponse = false
              this.requestState = 100
              source.close()
              return
            }

            if (data.error) {
              this.streamingResponse = false
              // 检查是否是用户主动取消
              if (
                data.error === 'Request was canceled by client' ||
                data.error === '已停止响应'
              ) {
                this.requestState = 100 // 用户主动取消，设置为成功状态
              } else {
                this.requestState = -100 // 其他错误
                // 只在非主动关闭时显示错误提示
                if (this.requestState !== 100) {
                  uni.showToast({
                    title: data.error,
                    icon: 'none',
                  })
                }
              }
              source.close()
              return
            }

            // 处理 DeepSeek 的流式响应格式
            if (data.choices && data.choices[0].delta.content) {
              const content = data.choices[0].delta.content
              const lastMsg = this.msgList[this.msgList.length - 1]
              lastMsg.content += content
            }

            // 滚动到最新消息
            this.$nextTick(() => {
              this.showLastMsg()
            })
          } catch (e) {
            // 忽略无效的 JSON 数据，不显示错误
            console.warn('Invalid SSE message:', e)
          }
        }

        source.onerror = (error) => {
          // 清除连接超时计时器
          clearTimeout(connectionTimeout)
          console.error('EventSource error details:', {
            url: source.url,
            readyState: source.readyState,
            error,
          })
          this.streamingResponse = false
          this.requestState = -100
          source.close()
          // // 只在非正常关闭时显示错误提示
          this.msgList.forEach((item, index) => {
            if (index === this.msgList.length - 1) {
              if (item.content.length <= 0) {
                item.content = '服务器错误!'
              }
            }
          })
          // if (this.requestState !== 100) {
          // 	uni.showToast({
          // 		title: '连接断开，请重试',
          // 		icon: 'none'
          // 	});
          // }
        }
      } catch (error) {
        console.error('发送消息失败:', error)
        this.requestState = -100
        this.streamingResponse = false
        uni.showToast({
          title: error.message || '发送失败',
          icon: 'none',
        })
      }
    },
    // 修改关闭方法
    closeSseChannel() {
      // 关闭当前的 SSE 连接
      if (sseChannel) {
        sseChannel.close()
        sseChannel = null
      }

      // 更新状态
      this.streamingResponse = false
      this.requestState = 100 // 设置为成功状态，因为这是用户主动取消
      this.msgList.forEach((item, index) => {
        if (index === this.msgList.length - 1) {
          if (item.content.length <= 0) {
            item.content = '已停止响应!'
          }
        }
      })
    },
    // 滚动窗口以显示最新的一条消息
    showLastMsg() {
      // 确保消息列表不为空
      if (this.msgList.length === 0) return

      this.$nextTick(() => {
        this.scrollIntoView = 'last-msg-item'
        // 强制更新视图
        this.$forceUpdate()
        this.$nextTick(() => {
          this.scrollIntoView = ''
        })
      })
    },
    // 保存消息到本地存储
    saveMsg() {
      try {
        if (this.msgList && this.msgList.length) {
          uni.setStorage({
            key: 'chatMsg',
            data: JSON.stringify(this.msgList),
            fail: (err) => {
              console.error('Storage save failed:', err)
            },
          })
        }
      } catch (e) {
        console.warn('Storage access failed:', e)
      }
    },
    // 从本地存储加载消息
    loadMsg() {
      try {
        uni.getStorage({
          key: 'chatMsg',
          success: (res) => {
            if (res.data) {
              this.msgList = JSON.parse(res.data)
            }
          },
          fail: (err) => {
            console.error('Storage load failed:', err)
          },
        })
      } catch (e) {
        console.warn('Storage access failed:', e)
      }
    },
    saveMsgList() {
      // 使用安全的存储访问方法
      safeStorage.set('chatHistory', JSON.stringify(this.msgList))
    },
  },
}
</script>

<style lang="scss">
/* #ifdef VUE3 && APP-PLUS */
@import '@/components/uni-ai-msg/uni-ai-msg.scss';
/* #endif */

$chat-warning-bg: #fff7e6;
$chat-warning-border: rgba(245, 124, 0, 0.32);
$chat-warning-color: #6f4a16;
$chat-warning-title-color: #8a3b00;
$chat-warning-accent: #f57c00;
$chat-warning-icon-bg: #f57c00;
$chat-warning-icon-color: #ffffff;
$chat-warning-shadow: 0 10rpx 28rpx rgba(245, 124, 0, 0.18);
$chat-space-xxs: 4rpx;
$chat-space-xs: 8rpx;
$chat-space-sm: 16rpx;
$chat-space-md: 24rpx;
$chat-content-width: 686rpx;
$chat-border-thin: 1rpx;
$chat-border-accent: 8rpx;
$chat-radius-sm: 999rpx;
$chat-radius-md: 16rpx;
$chat-text-sm: 24rpx;
$chat-text-md: 28rpx;
$chat-icon-size: 34rpx;
$chat-line-height-comfortable: 1.6;

/* #ifndef APP-NVUE */
page,
	/* #ifdef H5 */
	.container *,
	/* #endif */
	view,
	textarea,
	button {
  display: flex;
  box-sizing: border-box;
}

page {
  height: 100%;
  width: 100%;
}

/* #endif */

.stop-responding {
  width: 90px;
  height: 42rpx;
  line-height: 42rpx;
  font-size: 24rpx;
  border-radius: 20rpx;
  background-color: rgba(255, 255, 255, 0.6);
  color: rgba(0, 0, 0, 0.85);
  margin: 0 auto;
  justify-content: center;
  margin-bottom: 15px;
  /* #ifdef H5 */
  cursor: pointer;
  /* #endif */
}

.stop-responding:hover {
  box-shadow: 0 0 10px #aaa;
}

.container {
  height: 100%;
  background: linear-gradient(to bottom, #ffffff, #d3efff);
  flex-direction: column;
  align-items: center;
  justify-content: center;
}

.foot-box {
  width: 700rpx;
  height: 100rpx;
  margin-bottom: 16rpx;
  position: relative;

  &__bg {
    width: 100%;
    height: 100rpx;
    position: absolute;
    top: 0;
    background-color: rgba(255, 255, 255, 0.6);
    border-radius: 40rpx;
    backdrop-filter: blur(6px);
    -webkit-backdrop-filter: blur(6px);
    z-index: 0;
  }
}

.foot-box-content {
  justify-content: space-between;
  height: 100rpx;
  display: flex;
  align-items: center;
}

.send-btn-box {
  height: 64rpx;
  width: 64rpx;
  display: flex;
  justify-content: center;
  align-items: center;
  border-radius: 50%;
  background-color: rgba(255, 255, 255, 0.6);
  z-index: 1;
  margin-left: 24rpx;

  .send-icon {
    width: 40rpx;
    height: 40rpx;
    margin-left: -8rpx;
  }
}

.send-btn-box:active {
  background-color: rgba(255, 255, 255, 0.2);
  opacity: 0.4;
}

.textarea-box .textarea {
  max-height: 120px;
  min-height: 38rpx;
  font-size: 14px;
  /* #ifndef APP-NVUE */
  overflow: auto;
  /* #endif */
  width: 540rpx;
  margin-left: 40rpx;
  font-size: 14px;
}

/* #ifdef H5 */
/*隐藏滚动条*/
.textarea-box .textarea::-webkit-scrollbar {
  width: 0;
}

/* #endif */

.input-placeholder {
  color: #bbb;
  line-height: 18px;
}

.trash {
  width: 30rpx;
  margin-left: 10rpx;
}

.menu {
  justify-content: center;
  align-items: center;
  flex-shrink: 0;
}

.menu-item {
  width: 30rpx;
  margin: 0 10rpx;
}

.msg-list {
  height: 0; //不可省略，先设置为0 再由flex: 1;撑开才是一个滚动容器
  flex: 1;
  width: 750rpx;
  // border: 1px solid red;
}

.ai-report-disclaimer {
  width: $chat-content-width;
  margin: $chat-space-md auto $chat-space-xs;
  padding: $chat-space-sm $chat-space-md;
  flex-shrink: 0;
  flex-direction: column;
  background-color: $chat-warning-bg;
  border: $chat-border-thin solid $chat-warning-border;
  border-left: $chat-border-accent solid $chat-warning-accent;
  border-radius: $chat-radius-md;
  box-shadow: $chat-warning-shadow;
}

.ai-report-disclaimer__header {
  width: 100%;
  align-items: center;
  margin-bottom: $chat-space-xxs;
}

.ai-report-disclaimer__icon {
  width: $chat-icon-size;
  height: $chat-icon-size;
  margin-right: $chat-space-xs;
  border-radius: $chat-radius-sm;
  background-color: $chat-warning-icon-bg;
  color: $chat-warning-icon-color;
  font-size: $chat-text-sm;
  font-weight: 700;
  line-height: 1;
  text-align: center;
  align-items: center;
  justify-content: center;
}

.ai-report-disclaimer__title {
  color: $chat-warning-title-color;
  font-size: $chat-text-md;
  font-weight: 700;
  line-height: $chat-line-height-comfortable;
}

.ai-report-disclaimer__text {
  width: 100%;
  color: $chat-warning-color;
  font-size: $chat-text-sm;
  font-weight: 600;
  line-height: $chat-line-height-comfortable;
}

.noData {
  text-align: left;
  width: 690rpx;
  margin: 30upx;
  color: #aaa;
  font-size: 26upx;
}

.noDataImg {
  width: 200upx;
  height: 200upx;
  margin-top: 40vh;
}

.open-ad-btn-box {
  justify-content: center;
  margin: 10px 0;
}

.tip-ai-ing {
  align-items: center;
  flex-direction: column;
  font-size: 16upx;
  color: #919396;
  padding: 30upx;
}

.uni-link {
  margin-left: 5px;
  line-height: 20px;
}

.retries-box {
  justify-content: center;
  align-items: center;
  font-size: 16upx;
  padding: 30upx;
  color: #d2071b;
}

.retries-icon {
  margin-top: 1px;
  margin-left: 5px;
}
</style>
