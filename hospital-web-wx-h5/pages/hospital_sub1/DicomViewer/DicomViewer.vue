<template>
	<view class="dicom-viewer-page">
		<!-- 顶部信息 -->
		<view class="patient-wrapper">
			<view class="patient-info">影像信息列表</view>
		</view>
		<!-- 影像列表 -->
		<view class="dicom-list" v-if="reportData && reportData.imageUrls.length >0">
			<view class="dicom-item" v-for="(item,index) in reportData.imageUrls" :key="index"
				@click="handleDicomClick(item.url)">
				<view class="date">
					<view class="year">{{formatDate(item.imageDate)[0]}}</view>
					<view class="day">{{formatDate(item.imageDate)[1]}}</view>
				</view>
				<view class="detail">
					<view class="type">
						<span>{{reportData.checkDept}}</span>
						<span class="patientFrom">{{reportData.patientFrom}}</span>
					</view>
					<view class="des">
						<span>{{reportData.instrument}}</span>
						<span class="examination">{{reportData.examination}}</span>
					</view>
				</view>
			</view>
		</view>
		<!-- 无数据样式 -->
		<view v-else style="padding: 180rpx">
			<u-empty text="抱歉，暂无影像记录" mode="list"></u-empty>
		</view>
	</view>
</template>

<script>
	export default {
		data() {
			return {
				pageIndex: 1,
				pageSize: 10,
				patientList: [],
				patient: null,
				patientListShow: false,
				dicomList: [],
				reportData: ''
			}
		},
		methods: {
			//格式化时间字符串
			formatDate(timeString) {
				const date = new Date(timeString);
				const year = date.getFullYear().toString().slice(-2);
				const month = date.getMonth() + 1;
				const day = date.getDate();
				return [`${year}年${month}月`, `${day}`];
			},
			// 进入影像页面
			handleDicomClick(url) {
				this.patientListShow = false;
				uni.navigateTo({
					url: `/pages/hospital_sub1/Dicom/Dicom?url=${url}`
				})
			},
			// 显示更换患者弹出框
			showPatientListSelect() {
				this.patientListShow = true;
			},
			// 跳转患者绑定
			gotoPatientCreatePage() {
				this.patientListShow = false;
				uni.navigateTo({
					url: '/pages/hospital/patientCreate/patientCreate',
				});
			},
			// 获取患者列表
			fetchPatientList() {
				this.$u.api.patientListAll({}).then((res) => {
					if (res && res.succeed) {
						this.patientList = res.data || [];
						this.patient = this.patientList.find(item => item.isDefault == 1)
					}
					this.fetchData();
				})
			},
			// 切换患者回调
			patientSelect(patient) {
				this.patientListShow = false;
				if (!patient) {
					return;
				}
				this.patient = patient;
				this.pageIndex = 1;
				this.fetchData();
			},
			// 获取患者影像列表，测试用身份证号：'130530195801061522'
			fetchData() {
				this.$u.api
					.departmentImageList({
						pageNo: this.pageIndex,
						pageSize: this.pageSize,
						cardNo: this.patient.cardNo || '',
					})
					.then((res) => {
						uni.stopPullDownRefresh();

						if (res.data) {
							let {
								records,
								current
							} = res.data || {};

							this.pageIndex = current;
							if (this.pageIndex > 1) {
								this.dicomList = [...this.dicomList, ...records];
							} else {
								this.dicomList = records;
							}
							if (this.pageIndex > 1 && records.length <= 0) {
								uni.showToast({
									icon: 'none',
									title: '已经没有更多数据啦！',
								});
							}
						} else {
							uni.showToast({
								icon: 'none',
								title: res.msg
							})
						}
					})
					.catch((e) => {
						uni.stopPullDownRefresh();
					});
			},
		},
		// 下拉刷新
		onPullDownRefresh() {
			this.pageIndex = 1
			this.fetchData();
		},
		// 上拉加载更多
		onReachBottom() {
			// this.pageIndex = this.pageIndex + 1
			// this.fetchData();
		},
		onLoad(param) {
			this.reportData = JSON.parse(param.reportData) || ''
			console.log(this.reportData)
		}
	}
</script>

<style lang="stylus">
	.dicom-viewer-page {
		min-height: 100vh;
		background-color: #fafafa;

		.patient-wrapper {
			background-color: #3b71e8;
			color: #fff;
			padding: 20rpx 32rpx;
			font-size: 14PX;
			overflow: hidden;

			.patient-switch-btn {
				width: 140rpx;
				text-align: center;
				background-color: #fff;
				color: #3b71e8;
				padding: 10rpx 0;
				float: right;
				border-radius: 4rpx;
			}

			.patient-info {
				width: calc(100% - 150rpx);
				overflow: hidden;
				text-overflow: ellipsis;
				white-space: nowrap;
				float: left;
				padding-top: 10rpx;
			}
		}

		.dicom-list {
			font-size: 14px;

			.dicom-item {
				margin: 16rpx 16rpx 0 16rpx;
				display: flex;
				align-items: center;
				height: 120rpx;
				border-radius: 8rpx;
				padding: 32rpx;
				background-color: #ffffff;

				.date {
					height: 60rpx;
					width: 180rpx;
					display: flex;
					flex-direction: column;
					align-items: center;
					justify-content: center;
					font-size: 16px;
					color: #3b71e8;
					border-right: 2rpx solid #3b71e8;
					padding-right: 16rpx;

					.day {
						font-size: 20px;
						font-weight: bold;
					}
				}

				.detail {
					margin-left: 24rpx;
					display: flex;
					flex-direction: column;
					flex-grow: 1;

					.type {
						font-size: 16px;
						font-weight: bold;
						display: flex;
						align-items: center;
						justify-content: space-between;

						.patientFrom {
							color: green;
							font-weight: normal;
						}
					}

					.des {
						margin-top: 8rpx;
						color: #A7ACAD;
						display: flex;
						align-items: center;
						justify-content: space-between;

						.examination {
							color: red;
						}
					}
				}
			}
		}

		.patient-list-wrapper {
			min-height: 700rpx;
			height: 700rpx;
			overflow-y: scroll;
			padding-bottom: 40rpx;
			box-sizing: border-box;

			.patient-empty {
				text-align: center;
				color: #666;
				font-size: 14PX;
				padding: 40rpx 0;
			}

			.title {
				color: #666;
				font-size: 14PX;
				border-bottom: solid 1rpx #ddd;
				padding: 32rpx;
				box-sizing: border-box;

				.left-label {
					width: calc(100% - 150rpx);
					display: inline-block;
				}

				.right-btn {
					color: blue;
					font-size: 12PX;
					width: 150rpx;
					display: inline-block;
					text-align: right;
				}
			}

			.patient {
				padding 32rpx;
				background-color #fff;

				&:not(:last-child) {
					border-bottom dashed 1rpx #ddd;
				}

				.name {
					font-size 14PX;
				}

				.cardNo {
					font-size 12PX;
					color #666;
					display inline-block;
				}
			}
		}
	}
</style>