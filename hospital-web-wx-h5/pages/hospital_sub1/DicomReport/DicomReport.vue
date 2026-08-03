<template>
	<view class="check-report-page">
		<!-- 更换就诊人 -->
		<view class="patient-wrapper">
			<template v-if="patient">
				<view class="patient-info">{{ $handleName(patient.name) }}（{{
            $handleMobile(patient.mobile)
          }}）</view>
				<view class="patient-switch-btn" @click="showPatientListSelect()">更换</view>
			</template>
			<template v-else>
				<view class="patient-info">暂无就诊人（点击按钮添加就诊人）</view>
				<view class="patient-switch-btn" @click="gotoPatientCreatePage()">添加</view>
			</template>
		</view>
		<!-- 时间筛选 -->
		<view class="date-time-wraper">
			<view class="date-time-item" @click="dateFromShow = true">{{
        beginDate || '开始时间'
      }}</view>
			<view class="date-time-item" @click="dateThruShow = true">{{
        endDate || '截止时间'
      }}</view>
			<view class="query-btn" @click="searchBtnClick">查询</view>
		</view>
		<u-picker @confirm="dateFromConfirm" title="开始时间" :defaultTime="currentTime" mode="time" v-if="dateFromShow"
			v-model="dateFromShow" :params="timeParams"></u-picker>
		<u-picker @confirm="dateThruConfirm" title="截止时间" :defaultTime="currentTime" mode="time" v-if="dateThruShow"
			v-model="dateThruShow" :params="timeParams"></u-picker>
		<!-- 影像报告列表 -->
		<view>
			<view class="check-list-wrapper">
				<view v-if="!reportList || reportList.length <= 0" style="padding: 180rpx">
					<u-empty text="抱歉，暂无影像报告数据" mode="list"></u-empty>
				</view>
				<view class="row-wrapper" v-for="(item, index) in reportList" :key="index">
					<view class="title">
						<view class="dept-name">{{item.imageNo}}</view>
					</view>
					<view class="content">
						<view class="des-row">
							<view class="label">病人来源：</view>
							<view class="val">{{ item.patientFrom }}</view>
						</view>
						<view class="des-row">
							<view class="label">检查项目：</view>
							<view class="val">{{ item.checkItem }}</view>
						</view>
						<view class="des-row">
							<view class="label">检查时间：</view>
							<view class="val">{{ item.imageDate }}</view>
						</view>
						<view class="des-row">
							<view class="label">检查类型：</view>
							<view class="val">{{ item.instrument }}</view>
						</view>
						<view class="des-row">
							<view class="label">申请科室：</view>
							<view class="val">{{ item.requestDept }}</view>
						</view>
						<view class="des-row">
							<view class="label">申请医师：</view>
							<view class="val">{{ item.requestDoctor }}</view>
						</view>
						<view class="des-row">
							<view class="label">执行科室：</view>
							<view class="val">{{ item.checkDept }}</view>
						</view>
						<view class="operation-group">
							<view class="operation" @click="gotoDetail(item)">报告详情</view>
							<view class="operation" @click="gotoDicomViewer(item)">影像信息</view>
						</view>
					</view>
				</view>
			</view>
		</view>
		<!-- 就诊人选择弹出框 -->
		<u-popup v-model="patientListShow" mode="bottom">
			<view class="patient-list-wrapper">
				<view class="title">
					<view class="left-label">选择就诊人</view>
					<view class="right-btn" @click="gotoPatientCreatePage()">+&nbsp;添加就诊人</view>
				</view>
				<view class="patient-empty" v-if="!patientList || patientList.length === 0">
					暂无就诊人，请添加
				</view>
				<view class="patient" v-for="patient in patientList" :key="patient.id" @click="patientSelect(patient)">
					<view class="name">
						{{ $handleName(patient.name) }}
						<view class="cardNo">（{{ $handleCardNo(patient.cardNo) }}）</view>
					</view>
				</view>
			</view>
		</u-popup>
	</view>
</template>

<script>
	import {
		formatDate
	} from '@/utils/utils.js'
	export default {
		data() {
			let now = new Date();
			now.setDate(now.getDate() - 30);

			return {
				patientListShow: false,
				patientList: [],
				patient: null,
				currentTime: formatDate(new Date(), true),
				dateFromShow: false,
				dateThruShow: false,
				timeParams: {
					year: true,
					month: true,
					day: true,
				},
				beginDate: formatDate(now, false),
				endDate: formatDate(new Date(), false),
				reportList: [],
				pageIndex: 1,
				pageSize: 100,
				loading: false,
			};
		},
		// 下拉刷新
		onPullDownRefresh() {
			this.pageIndex = 1
			this.fetchData();
		},
		// 上拉加载
		onReachBottom() {
			// this.pageIndex = this.pageIndex + 1
			// this.fetchData();
		},
		methods: {
			// 进入报告详情
			gotoDetail(item) {
				if (!item) {
					return;
				}
				uni.navigateTo({
					url: `/pages/hospital_sub1/DicomReportDetail/DicomReportDetail?reportData=${JSON.stringify(item)}`,
				});
			},
			// 进入影像列表
			gotoDicomViewer(item) {
				if (item.series.length <= 0) {
					uni.showToast({
						icon: 'none',
						title: '暂无影像信息！',
					});
					return;
				}
				uni.navigateTo({
					url: `/pages/hospital_sub1/Dicom/Dicom?reportData=${JSON.stringify(item)}`,
				});
			},
			dateFromConfirm(date) {
				let {
					year,
					month,
					day
				} = date;
				this.beginDate = `${year}-${month}-${day}`;
			},
			dateThruConfirm(date) {
				let {
					year,
					month,
					day
				} = date;
				this.endDate = `${year}-${month}-${day}`;
			},
			// 获取报告列表
			fetchData() {
				this.$u.api
					.departmentImageList({
						pageNo: this.pageIndex,
						pageSize: this.pageSize,
						cardNo: this.patient ? this.patient.cardNo : '',
						beginDate: this.beginDate,
						endDate: this.endDate,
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
								this.reportList = [...this.reportList, ...records];
							} else {
								this.reportList = records;
							}
							if (this.pageIndex > 1 && records.length <= 0) {
								uni.showToast({
									icon: 'none',
									title: '已经没有更多数据啦！',
								});
							}
						}
						this.loading = false
						// 无就诊人提醒
						this.$warnPatient(this.patient);
					})
					.catch((e) => {
						uni.stopPullDownRefresh();
						this.loading = false
					});
			},
			// 弹出就诊人选择
			showPatientListSelect() {
				this.patientListShow = true;
			},
			// 获取就诊人列表
			fetchPatientList() {
				this.$u.api.patientListAll({}).then((res) => {
					if (res && res.succeed) {
						this.patientList = res.data || [];
						if (this.patientList.length > 0) {
							if (!this.patient) {
								this.patient = this.patientList[0]
							}
						}
						// this.patient = this.patientList.find(item => item.isDefault == 1)
					}
					if (this.reportList.length <= 0) {
						this.fetchData();
					} 
				}).catch(e => {
					this.loading = false;
				});
			},
			// 进入添加就诊人页面
			gotoPatientCreatePage() {
				this.patientListShow = false;
				uni.navigateTo({
					url: '/pages/hospital/patientCreate/patientCreate',
				});
			},
			// 就诊人选择回调
			patientSelect(patient) {
				this.patientListShow = false;
				if (!patient) {
					return;
				}
				this.patient = patient;
				this.pageIndex = 1;
				this.fetchData();
			},
			// 查询
			searchBtnClick() {
				this.fetchData();
			},
		},
		// 初始化
		// onLoad() {
		// 	let that = this
		// 	this.fetchPatientList();
		// 	uni.$on('refresh', () => {
		// 		if (!that.loading) {
		// 			that.loading = true
		// 			console.log('this.loading', that.loading)
		// 			console.log('refresh data....')
		// 			that.fetchPatientList();
		// 		}
		// 	})
		// },
		onShow() {
			this.fetchPatientList();
		}
	};
</script>

<style lang="stylus">
	.check-report-page {
		background-color: #fafafa;
		min-height: 100vh;

		.date-time-wraper {
			padding: 0 32rpx 20rpx 32rpx;
			background-color: #3b71e8;
			color: #fff;
			display: flex;

			.date-time-item {
				flex: 1;
				text-align: center;
				box-sizing: border-box;
				border: solid 2rpx #fff;
				border-radius: 8rpx;
				padding: 10rpx 0;
				display: inline-block;
				margin-right: 16rpx;
			}

			.query-btn {
				width: 140rpx;
				text-align: center;
				background-color: #fff;
				color: #3b71e8;
				padding: 10rpx 0;
				float: right;
				border-radius: 4rpx;
			}
		}

		.empty-list {
			display: flex;
			height: 750rpx;
			width: 100%;
			justify-content: center;
			align-items: center;
			flex-direction: column;
			color: #666;
			font-size: 14px;
		}

		.patient-wrapper {
			background-color: #3b71e8;
			color: #fff;
			padding: 20rpx 32rpx;
			font-size: 14px;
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

		.patient-list-wrapper {
			min-height: 700rpx;
			height: 700rpx;
			overflow-y: scroll;
			padding-bottom: 40rpx;
			box-sizing: border-box;

			.patient-empty {
				text-align: center;
				color: #666;
				font-size: 14px;
				padding: 40rpx 0;
			}

			.title {
				color: #666;
				font-size: 14px;
				border-bottom: solid 1rpx #ddd;
				padding: 32rpx;
				box-sizing: border-box;

				.left-label {
					width: calc(100% - 150rpx);
					display: inline-block;
				}

				.right-btn {
					color: blue;
					font-size: 12px;
					width: 150rpx;
					display: inline-block;
					text-align: right;
				}
			}

			.patient {
				padding: 32rpx;
				background-color: #fff;

				&:not(:last-child) {
					border-bottom: dashed 1rpx #ddd;
				}

				.name {
					font-size: 14px;
				}

				.cardNo {
					font-size: 12px;
					color: #666;
					display: inline-block;
				}
			}
		}

		.check-list-wrapper {
			padding-bottom: 1rpx;

			.row-wrapper {
				box-shadow: 0 0 16rpx 1rpx rgba(0, 0, 0, 0.1);
				background-color: #fff;
				border-radius: 16rpx;

				margin: 20rpx;

				.title {
					padding: 20rpx 32rpx;
					overflow: hidden;
					border-bottom: solid 2rpx #ddd;
					display: flex;
					align-items: center;
					justify-content: space-between;

					.dept-name {
						font-size: 16px;
						overflow: hidden;
						text-overflow: ellipsis;
						white-space: nowrap;
						flex-grow: 1;
					}

					.payment-status {
						flex-shrink: 0;
					}
				}

				.content {
					padding: 32rpx;

					.des-row {
						margin-bottom: 16rpx;
						display: flex;
						align-items: center;

						.label {
							display: inline-block;
							color: #666;
						}

						.space {
							margin-left: 55rpx;
						}

						.val {
							margin-left: 8rpx;
							display: inline-block;
							overflow: hidden;
							text-overflow: ellipsis;
							white-space: nowrap;
							width: 70%;

							&.red {
								color: red;
							}
						}
					}

					.operation-group {
						display: flex;
						align-items: center;
						justify-content: flex-end;
						padding-top: 8rpx;

						.operation {
							display: flex;
							align-items: center;
							justify-content: center;
							padding: 10rpx 20rpx;
							border-radius: 16rpx;
							border: solid 2rpx #3b71e8;
							margin-left: 20rpx;
							background-color: #3b71e8;
							color: #fff;
						}
					}

					.item-content {
						background-color: #eee;
						padding: 32rpx;
						margin-top: 32rpx;

						.item-content-row {
							color: #666;

							&:not(:last-child) {
								margin-bottom: 16rpx
							}
						}
					}

					.btn-wrapper {
						overflow: hidden;
						margin-top: 32rpx;

						.payment-btn {
							background-color: #3b71e8;
							color: #fff;
							padding: 16rpx 32rpx;
							border-radius: 8rpx;
							float: right;
						}
					}
				}
			}
		}

	}
</style>