<template>
	<view class="msg-item" v-if="!msg.isDelete">
		<view class="create_time-box">
			<uni-dateformat v-if="msg.create_time" class="create_time" :date="msg.create_time"
				format="MM/dd hh:mm:ss"></uni-dateformat>
		</view>
		<view :class="{reverse:!msg.isAi}">
			<view class="userInfo">
				<image class="avatar" :src="msg.isAi?'../../static/ai-micro/anlogo.png':userDetail.avatar"
					mode="widthFix" />
			</view>
			<view class="content">
				<view v-if="msg.isAi" class="content__bg"></view>
				<view v-if="msg.isAi" style="padding: 12px 10px;" class="rich-text-box"
					:class="{'show-cursor':showCursor}" ref="rich-text-box">
					<rich-text v-if="nodes&&nodes.length" space="nbsp" :nodes="nodes"
						@itemclick="trOnclick"></rich-text>
					<!-- <rich-text v-else space="nbsp" :nodes="displayNodes"></rich-text> -->
				</view>
				<view v-else>
					<view class="chat-user-mag">{{msgContent}}</view>
				</view>
				<view v-if="msg.isAi && nodes&&nodes.length" class="menu-box" :class='{"menu-box-ai":msg.isAi}'>
					<image class="more-icon" src="../../static/ai-micro/msg_copy.png" @click="copy" />
					<image v-if="isLastMsg && msg.isAi" class="more-icon" src="../../static/ai-micro/msg_refres.png"
						@click="changeAnswer" />
				</view>
			</view>
		</view>
	</view>
</template>

<script>
	// 引入markdown-it库
	import MarkdownIt from '@/lib/markdown-it.min.js';

	// hljs是由 Highlight.js 经兼容性修改后的文件，请勿直接升级。否则会造成uni-app-vue3-Android下有兼容问题
	import hljs from "@/lib/highlight/highlight-uni.min.js";

	// 引入html-parser.js库
	import parseHtml from '@/lib/html-parser.js';

	// console.log('hljs--',hljs);
	// console.log('hljs--',hljs.getLanguage('js'));

	// 为复制代码功能保留代码内容
	let codeDataList = []

	// 初始化 MarkdownIt库
	const markdownIt = MarkdownIt({
		// 在源码中启用 HTML 标签
		html: true,
		// 如果结果以 <pre ... 开头，内部包装器则会跳过。
		highlight: function(str, lang) {
			// if (lang && hljs.getLanguage(lang)) {
			// 	console.error('lang', lang)
			// 	try {
			// 		return '<pre class="hljs" style="padding: 5px 8px;margin: 5px 0;overflow: auto;display: block;"><code>' +
			// 			hljs.highlight('lang', str, true).value +
			// 			'</code></pre>';
			// 	} catch (__) {}
			// }
			// 经过highlight.js处理后的html
			let preCode = ""
			try {
				preCode = hljs.highlightAuto(str).value
			} catch (err) {
				// console.log('err',err);
				preCode = markdownIt.utils.escapeHtml(str);
			}


			// 以换行进行分割
			const lines = preCode.split(/\n/).slice(0, -1)
			// 添加自定义行号
			let html = lines.map((item, index) => {
				// 去掉空行
				if (item == '') {
					return ''
				}
				return '<li><span class="line-num" data-line="' + (index + 1) + '"></span>' + item +
					'</li>'
			}).join('')
			html = '<ol style="padding: 0px 30px;">' + html + '</ol>'

			// 代码复制功能
			codeDataList.push(str)
			let htmlCode =
				`<div style="background:#0d1117;margin-top: 5px;color: #888;padding:5px 0;border-radius: 5px;">`
			// #ifndef MP-WEIXIN
			htmlCode += `<div style="text-align: end;font-size: 12px;">`
			htmlCode +=
				`${lang}<a class="copy-btn" code-data-index="${codeDataList.length - 1}" style="cursor: pointer;"> 复制代码 </a>`
			htmlCode += `</div>`
			// #endif
			htmlCode +=
				`<pre class="hljs" style="padding:0 8px;margin-bottom:5px;overflow: auto;display: block;border-radius: 5px;"><code>${html}</code></pre>`;
			htmlCode += '</div>'
			return htmlCode
		}
	})

	export default {
		name: "uni-ai-msg",
		data() {
			return {
				// 悬浮的复制按钮的左边距
				left: "-100px",
				// 悬浮的复制按钮的上边距
				top: "-100px",
				userDetail: {
					avatar: '../../static/ai-micro/avatar.png'
				},
				baseText: 'AI正在思考中',
				dots: '...',
				displayNodes: 'AI正在思考中...',
			};
		},
		mounted() {},
		created() {
			let that = this;
			that.userDetail.avatar = uni.getStorageSync('avatar');
			this.startTypingAnimation();
		},
		onUnload() {
			clearInterval(this.blinkInterval);
		},
		props: {
			// 是否显示鼠标闪烁的效果
			showCursor: {
				type: [Boolean, Number],
				default () {
					return false
				}
			},
			isLastMsg: {
				type: Boolean,
				default () {
					return false
				}
			},
			msg: {
				type: Object,
				default () {
					return {
						content: "",
						isDelete: false
					}
				}
			},
		},
		computed: {
			msgContent() {
				return this.msg.content
			},
			nodes() {
				if (!this.msgContent) {
					return this.displayNodes;//处理特殊情况，比如网络异常导致的响应的 content 的值为空
				}
				let htmlString = ''
				// 修改转换结果的htmlString值 用于正确给界面增加鼠标闪烁的效果
				// 判断markdown中代码块标识符的数量是否为偶数
				if (this.msgContent.split("```").length % 2) {
					let msgContent = this.msgContent
					if (msgContent[msgContent.length - 1] != '\n') {
						msgContent += '\n'
					}
					msgContent += ' <span class="cursor">|</span>'
					htmlString = markdownIt.render(msgContent);
				} else {
					htmlString = markdownIt.render(this.msgContent) + ' \n <span class="cursor">|</span>';
				}

				// #ifndef APP-NVUE
				return htmlString
				// #endif

				// nvue模式下将htmlString转成htmlArray，其他情况rich-text内部转
				// 注：本示例项目还没使用nvue编译

				// #ifdef APP-NVUE
				return parseHtml(htmlString)
				// #endif
			}
		},
		methods: {
			startTypingAnimation() {
				this.typingInterval = setInterval(() => {
					// 如果还没显示完所有点
					if (this.dotIndex < this.dots.length) {
						this.displayNodes = this.baseText + this.dots.slice(0, this.dotIndex + 1);
						this.dotIndex++;
					} else {
						// 显示完所有点后，重置索引重新开始
						this.dotIndex = 0;
						this.displayNodes = this.baseText;
					}
				}, 300);
			},
			trOnclick(e) {
				console.log(e);
				let {
					attrs
				} = e.detail.node
				console.log({
					attrs
				});
				let {
					"code-data-index": codeDataIndex,
					"class": className
				} = attrs
				if (className == 'copy-btn') {
					// console.log('codeDataList[codeDataIndex]',codeDataList[codeDataIndex]);
					uni.setClipboardData({
						data: codeDataList[codeDataIndex],
						showToast: false,
						success() {
							uni.showToast({
								title: '复制成功',
								icon: 'none'
							});
						}
					})
				}
			},
			changeAnswer() {
				this.$emit('changeAnswer')
			},
			// 复制文本内容到系统剪切板
			copy() {
				uni.setClipboardData({
					data: this.msgContent,
					showToast: false,
					success() {
						uni.showToast({
							title: '复制成功',
							icon: 'none'
						});
					}
				})
			},
		}
	}
</script>

<style lang="scss">
	/* #ifndef APP-NVUE */
	view,
	textarea,
	button,
	.page {
		display: flex;
		box-sizing: border-box;
	}

	/* #endif */

	.userInfo {
		flex-direction: column;
		margin-top: -20rpx;
	}

	.msg-item {
		position: relative;
		width: 750rpx;
		flex-direction: column;
		padding: 0 15px;
		padding-bottom: 15px;
	}

	.avatar {
		width: 40rpx;
		height: 40rpx;
		border-radius: 50%;
	}

	.create_time {
		font-size: 12px;
		padding: 5px 0;
		padding-top: 0;
		color: #aaa;
		text-align: center;
		width: 750rpx;
		/* #ifdef MP */
		display: flex;
		/* #endif */
		justify-content: center;
	}

	.content {
		/* #ifndef APP-NVUE */
		max-width: calc(95% - 16rpx);
		/* #endif */
		position: relative;
		border-radius: 5px;
		margin-left: 12rpx;
		/* #ifndef APP-NVUE */
		word-break: break-all;
		user-select: text;
		cursor: text;
		/* #endif */
		flex-direction: column;
		font-size: 28rpx;

		&__bg {
			height: 100%;
			width: 100%;
			position: absolute;
			top: 0;
			background-color: rgba(255, 255, 255, 0.6);
			border-radius: 0rpx 10rpx 10rpx 10rpx;
			backdrop-filter: blur(6px);
			-webkit-backdrop-filter: blur(6px);
			z-index: 0;
		}

		.chat-user-mag {
			padding: 12px 10px;
			background-color: rgba(22, 93, 255, 0.8);
			border-radius: 10rpx 0rpx 10rpx 10rpx;
			backdrop-filter: blur(2px);
			-webkit-backdrop-filter: blur(2px);
			color: #fff;
			z-index: 1;
		}
	}

	.menu-box {
		height: 40rpx;
		margin: 0rpx 32rpx 24rpx 0rpx;
		flex-direction: row;
		justify-content: flex-end;
		align-items: center;
	}

	.menu-box-ai {
		left: auto;
		right: -20px;
	}

	.more-icon {
		width: 28rpx;
		height: 28rpx;
		color: #d4d4d4;
		margin-left: 40rpx;
	}

	.change-answer {
		margin-bottom: 5px;
		position: relative;
		transform: rotate(90deg);
	}

	/* #ifdef H5 */
	.uni-icons {
		opacity: 0.6;
	}

	.uni-icons:hover {
		opacity: 1;
	}

	/* #endif */

	.pointer {
		cursor: pointer;
	}

	.pointer:hover {
		color: #BBB;
	}

	/* #ifndef APP-NVUE */
	.content ::v-deep rich-text {
		max-width: 100%;
		overflow: auto;
	}

	code .l:before {
		color: #516363;
		position: absolute;
		left: 15px;
		content: counter(step);
		counter-increment: step;
	}

	/* #endif */


	.reverse {
		flex-direction: row-reverse;
	}

	.reverse .content {
		margin-left: 0;
		margin-right: 10px;
	}

	.reverse-align {
		align-items: flex-end;
	}

	.create_time-box {
		margin-top: 15px;
		justify-content: center;
	}

	/* #ifdef H5 */
	a.copy-btn:hover {
		color: #259939;
	}

	/* #endif */


	/* #ifndef VUE3 && APP-PLUS */
	@import "@/components/uni-ai-msg/uni-ai-msg.scss";
	/* #endif */
</style>