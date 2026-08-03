<template>
	<view class="home-page">
		<u-swiper v-if="banners && banners.length > 0" :height="300" :list="banners" />

		<view style="margin-top: 32rpx" v-show="noticeMsgList.length > 0">
			<u-notice-bar :list="noticeMsgList"></u-notice-bar>
		</view>

		<view class="fun-grid-new">
			<view v-if="setting.homeTopMenus.register" class="fun-item-new" @click="gotoPage('/pages/hospital/departmentSelect/departmentSelect')">
				<!-- #ifdef MP-ALIPAY -->
				<u-badge v-if="mfrstre" size="mini" type="success" img="/static/imgs/mfrstre_tag.png" :absolute="true"
					:offset="[20, -10]" />
				<!-- #endif -->
				<u-icon color="#2C91F1" name="plus" :size="50"></u-icon>
				<view class="fun-item-new-label">门诊挂号</view>
			</view>

			<view v-if="setting.homeTopMenus.outpatientPay" class="fun-item-new" @click="
          gotoPage('/pages/hospital_sub1/OutpatientRecord/OutpatientRecord')
        ">
				<u-icon color="#4751E7" name="rmb" :size="50"></u-icon>
				<view class="fun-item-new-label">诊间支付</view>
			</view>
			<!-- <view class="fun-item-new" @click="gotoPage('/pages/hospital_sub1/TestReport/TestReport')">
				<u-icon color="#04BA9B" name="file-text" :size="50"></u-icon>
				<view class="fun-item-new-label">检查结果</view>
			</view> -->
			<view v-if="setting.homeTopMenus.checkReport" class="fun-item-new" @click="gotoPage('/pages/hospital_sub1/CheckReport/CheckReport')">
				<!-- #ifdef MP-ALIPAY -->
				<u-badge v-if="mfrstre" size="mini" type="success" img="/static/imgs/mfrstre_tag.png" :absolute="true"
					:offset="[20, -10]" />
				<!-- #endif -->
				<u-icon color="#2990F0" name="file-text" :size="50"></u-icon>
				<view class="fun-item-new-label">检验结果</view>
			</view>
			<view v-if="setting.homeTopMenus.inpatientDeposit" class="fun-item-new" @click="
          gotoPage('/pages/hospital_sub1/inpatientRecord/inpatientRecord')
        ">
				<u-icon color="#FBB204" name="rmb-circle" :size="50"></u-icon>
				<view class="fun-item-new-label">住院押金</view>
			</view>
			<view v-if="setting.homeTopMenus.registerRecord" class="fun-item-new" @click="
			    gotoPage('/pages/hospital/registerRecordList/registerRecordList')
			  ">
				<u-icon color="#09B2E3" name="list" :size="50"></u-icon>
				<view class="fun-item-new-label">挂号记录</view>
			</view>
			<!-- 汝州妇幼保健院有问卷调查和体检报告，没有住院清单 -->
			<view v-if="setting.hospitalFlag == 1 && setting.homeTopMenus.questionPaper" class="fun-item-new"
				@click="gotoPage('/pages/hospital_sub1/questionPaperList/questionPaperList')">
				<u-icon color="#ED4142" name="order" :size="50"></u-icon>
				<view class="fun-item-new-label">问卷调查</view>
			</view>
			<view v-if="setting.hospitalFlag == 1 && setting.homeTopMenus.healthReport" class="fun-item-new"
				@click="gotoPage('/pages/hospital_sub1/Health/Health')">
				<u-icon color="green" name="scan" :size="50"></u-icon>
				<view class="fun-item-new-label">体检报告</view>
			</view>
			<view v-if="setting.hospitalFlag != 1 && setting.homeTopMenus.inpatientList" class="fun-item-new" @click="gotoPage('/pages/hospital_sub1/inpatientList/inpatientList')">
				<u-icon color="#0BA5EC" name="order" :size="50"></u-icon>
				<view class="fun-item-new-label">住院清单</view>
			</view>
			<view v-if="setting.homeTopMenus.dicomReport" class="fun-item-new" @click="gotoPage('/pages/hospital_sub1/DicomReport/DicomReport')">
				<u-icon color="purple" name="photo" :size="50"></u-icon>
				<view class="fun-item-new-label">影像检查</view>
			</view>

			<!-- 本六不需要 隐藏 -->
			<!--  <view
        class="fun-item-new"
        @click="gotoPage('/pages/hospital_sub1/Health/Health')"
      >
        <u-icon color="green" name="scan" :size="50"></u-icon>
        <view class="fun-item-new-label">体检报告</view>
      </view> -->
			<!-- <view
        class="fun-item-new"
        @click="gotoPage('/pages/hospital_sub1/clouldCheckReport/index')"
      >
        <u-icon color="green" name="scan" :size="50"></u-icon>
        <view class="fun-item-new-label">体检报告</view>
      </view> -->

			<!-- <view
        class="fun-item-new"
        @click="gotoPage('/pages/hospital_sub1/covid19Check/index')"
      >
        <u-icon color="#04BA9B" name="fingerprint" :size="50"></u-icon>
        <view class="fun-item-new-label">核酸检测</view>
      </view> -->
		</view>

		<view class="fun-gird">
			<view class="gird-row">
				<view class="fun-col" @click="
            gotoPage('/pages/hospital_sub1/hospitalLocation/hospitalLocation')
          ">
					<image class="fun-icon" src="../../../static/imgs/1.jpg" />
					<view class="fun-label">智能导航</view>
				</view>
				<view class="fun-col" @click="
            gotoPage(
              '/pages/hospital_sub1/informationList/informationList?typeId=5',
            )
          ">
					<image class="fun-icon" src="../../../static/imgs/6.jpg" />
					<view class="fun-label">就诊指南</view>
				</view>
				<view class="fun-col" @click="
            gotoPage(
              '/pages/hospital_sub1/informationList/informationList?typeId=4',
            )
          ">
					<image class="fun-icon" src="../../../static/imgs/5.jpg" />
					<view class="fun-label">健康科普</view>
				</view>
				<!--
				<view class="fun-col" @click="gotoPage('/pages/hospital_sub1/hospitalLocation/hospitalLocation')">
					<view class="iconfont icon-dituzuobiao"></view>
					<view class="fun-label">交通导航</view>
				</view>
				<view class="fun-col" @click="gotoPage('/pages/hospital/departmentList/departmentList')">
					<view class="iconfont icon-keshi"></view>
					<view class="fun-label">科室信息</view>
				</view>
				-->
			</view>
			<view class="gird-row">
				<view class="fun-col" @click="
            gotoPage(
              '/pages/hospital_sub1/informationList/informationList?typeId=2',
            )
          ">
					<image class="fun-icon" src="../../../static/imgs/2.jpg" />
					<view class="fun-label">医院新闻</view>
				</view>
				<view class="fun-col" @click="
            gotoPage(
              '/pages/hospital_sub1/informationList/informationList?typeId=3',
            )
          ">
					<image class="fun-icon" src="../../../static/imgs/3.jpg" />
					<view class="fun-label">医疗保险</view>
				</view>
				<view class="fun-col" @click="
            gotoPage(
              '/pages/hospital_sub1/informationList/informationList?typeId=1',
            )
          ">
					<image class="fun-icon" src="../../../static/imgs/4.jpg" />
					<view class="fun-label">最新文章</view>
				</view>
			</view>
		</view>

		<view class="fun-wrapper" v-if="false">
			<view class="fun-title">医院信息</view>
			<view class="fun-item-wrapper">
				<!--
				<view class="fun-item" @click="gotoPage('/pages/hospital/mainDepartment/mainDepartment')">
					<view class="item-icon">
						<view class="iconfont icon-zhuankezhuanbing"></view>
					</view>
					<view class="item-label">特色专科</view>
				</view>
				<view class="fun-item" @click="gotoPage('/pages/hospital/mainDoctor/mainDoctor')">
					<view class="item-icon">
						<view class="iconfont icon-zhuankeyisheng"></view>
					</view>
					<view class="item-label">特色专家</view>
				</view>
				-->
				<view class="fun-item">
					<view class="item-icon">
						<view class="iconfont icon-juecebaogao"></view>
					</view>
					<view class="item-label">就诊指南</view>
				</view>
				<view class="fun-item" @click="
            gotoPage('/pages/hospital_sub1/hospitalLocation/hospitalLocation')
          ">
					<view class="item-icon">
						<view class="iconfont icon-dituzuobiao"></view>
					</view>
					<view class="item-label">交通导航</view>
				</view>
				<view class="fun-item" @click="gotoPage('/pages/hospital/departmentList/departmentList')">
					<view class="item-icon">
						<view class="iconfont icon-keshi"></view>
					</view>
					<view class="item-label">科室信息</view>
				</view>
			</view>
		</view>

		<view class="fun-wrapper" v-if="false">
			<view class="fun-title">门诊中心</view>
			<view class="fun-item-wrapper">
				<view class="fun-item" @click="gotoPage('/pages/hospital/departmentSelect/departmentSelect')">
					<view class="item-icon">
						<view class="iconfont icon-menzhenguahao"></view>
					</view>
					<view class="item-label">门诊挂号</view>
				</view>
				<view class="fun-item" @click="
            gotoPage('/pages/hospital_sub1/OutpatientRecord/OutpatientRecord')
          ">
					<view class="item-icon">
						<view class="iconfont icon-jiaofei-xianxing"></view>
					</view>
					<view class="item-label">门诊清单</view>
				</view>
				<view class="fun-item" @click="gotoPage('/pages/hospital_sub1/CheckReport/CheckReport')">
					<view class="item-icon">
						<view class="iconfont icon-wendang"></view>
					</view>
					<view class="item-label">检查报告</view>
				</view>
				<view class="fun-item" @click="gotoPage('/pages/hospital_sub1/TestReport/TestReport')">
					<view class="item-icon">
						<view class="iconfont icon-wendang"></view>
					</view>
					<view class="item-label">检验报告</view>
				</view>
			</view>
		</view>

		<view class="fun-wrapper" v-if="false">
			<view class="fun-title">住院中心</view>
			<view class="fun-item-wrapper">
				<view class="fun-item" @click="
            gotoPage('/pages/hospital_sub1/inpatientRecord/inpatientRecord')
          ">
					<view class="item-icon">
						<view class="iconfont icon-jiaofei-xianxing"></view>
					</view>
					<view class="item-label">预交款缴费</view>
				</view>
			</view>
		</view>

		<view class="box-wrapper">
			<view class="title-wrapper">
				<view class="title">特色专科</view>
				<view class="btn" v-if="departmentMore" @click="gotoPage('/pages/hospital/mainDepartment/mainDepartment')">查看更多
				</view>
			</view>
			<view class="content-wrapper" v-if="departments && departments.length > 0">
				<view class="item-wrapper" v-for="department in departments" :key="department.id"
					@click="gotoDepartmentDetail(department.id)">
					<view class="cover-image" :style="{ backgroundImage: 'url(' + department.imageUrl + ')' }"></view>
					<view class="item-name">{{ department.deptName }}</view>
				</view>
			</view>
			<view v-else style="padding: 32rpx">
				<u-empty text="暂无特色专科" mode="list"></u-empty>
			</view>
		</view>

		<view class="box-wrapper">
			<view class="title-wrapper">
				<view class="title">特色专家</view>
				<view class="btn" v-if="doctorMore" @click="gotoPage('/pages/hospital/mainDoctor/mainDoctor')">查看更多</view>
			</view>
			<view class="content-wrapper" v-if="doctors && doctors.length > 0">
				<view class="doctor-wrapper" v-for="doctor in doctors" :key="doctor.id" @click="gotoDoctorDetail(doctor.id)">
					<view class="doctor-left">
						<view class="doctor-avatar" :style="{ backgroundImage: 'url(' + doctor.imageUrl + ')' }"></view>
					</view>
					<view class="doctor-right">
						<view class="name">{{ doctor.doctorName }}</view>
						<view class="tag">{{ doctor.professionalTitle }}&nbsp;&nbsp;{{
                doctor.deptName || ''
              }}</view>
						<view class="des">
							<mp-html :content="doctor.speciality || '暂无简介'" />
						</view>
					</view>
				</view>
			</view>
			<view v-else style="padding: 32rpx">
				<u-empty text="暂无特色专家" mode="list"></u-empty>
			</view>
		</view>
	</view>
</template>

<script>
	import mpHtml from 'mp-html/dist/uni-app/components/mp-html/mp-html';
	import setting from '@/common/setting.js'
	export default {
		components: {
			mpHtml,
		},
		data() {
			return {
				mfrstre: getApp().globalData.mfrstre || false,

				hospital: null,
				banners: [],
				noticeList: [],
				noticeMsgList: [],

				doctors: [],
				departments: [],

				departmentMore: false,
				doctorMore: false,
				setting: setting,
			};
		},
		methods: {
			gotoDoctorDetail(doctorId) {
				uni.navigateTo({
					url: '/pages/hospital/doctorDetail/doctorDetail?doctorId=' + doctorId,
				});
			},
			gotoDepartmentDetail(id) {
				uni.navigateTo({
					url: '/pages/hospital/departmentDetail/departmentDetail?departmentId=' +
						id,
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
			fetchData() {
				this.$u.api
					.homeData()
					.then((res) => {
						uni.stopPullDownRefresh();
						if (res && res.succeed) {
							let {
								hospital,
								bannerImages = [],
								noticeList = [],
								noticeMsgList = [],
								doctors = [],
								departments = [],
								departmentMore = false,
								doctorMore = false,
							} = res.data;
							this.doctorMore = doctorMore;
							this.departmentMore = departmentMore;
							this.hospital = hospital;
							this.banners = bannerImages;
							this.noticeList = noticeList;
							this.noticeMsgList = !noticeMsgList || noticeMsgList.length === 0 ? [] :
								noticeMsgList;
							this.doctors = doctors;
							this.departments = departments;

							let {
								name = '互联网医院'
							} = hospital || {};

							uni.setNavigationBarTitle({
								title: name,
							});
							//#ifdef H5
							document.getElementsByTagName('title')[0].innerText = name;
							//#endif

							//打印下通知消息
							console.log("noticeMsgList=", this.noticeMsgList)
						}
					})
					.catch((e) => {
						uni.stopPullDownRefresh();
					});
			},
		},
		onPullDownRefresh() {
			this.fetchData();
		},
		mounted() {
			this.fetchData();
		},
	};
</script>

<style lang="stylus">
	.home-page {
		background-color #fafafa;
		padding-bottom 220rpx;
		min-height 100vh;
		box-sizing border-box;

		.fun-grid-new {
			display: flex;
			flex-wrap: wrap;
			background-color: #fff;

			.content {
				display: flex;
				flex-wrap: wrap;
			}

			.fun-item-new {
				position: relative;
				width: 25%;
				display: flex;
				justify-content: center;
				align-items: center;
				flex-direction: column;
				height: calc(750rpx / 4);

				.fun-item-new-label {
					font-size: 14PX;
					margin-top: 10rpx;
				}
			}
		}

		.fun-gird {
			overflow hidden;
			margin-top 32rpx;
			box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.06);
			border-top solid 1rpx #ddd;

			.gird-row {
				overflow hidden;
				border-bottom solid 1rpx #ddd;
				background-color #fff;

				.fun-col {
					width 33%;
					float left;
					height 200rpx;
					display flex;
					justify-content center;
					align-items center;
					flex-direction column;

					&:not(:last-child) {
						border-right solid 1rpx #ddd;
					}

					.fun-icon {
						width 60rpx;
						height 60rpx
					}

					.fun-label {
						margin-top 12rpx;
						font-size 14PX;
					}
				}

				&:not(:last-child) {
					border-bottom solid 1rpx #ddd;
				}
			}
		}

		.box-wrapper {
			background-color #fff;
			box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.06);
			margin-top 32rpx;

			.title-wrapper {
				height 100rpx;
				line-height 100rpx;
				overflow hidden;
				border-bottom solid 1rpx #ddd;

				.title {
					font-size 14PX;
					float left;
					padding-left 32rpx;
				}

				.btn {
					float right;
					font-size 14PX;
					color #666;
					padding-right 32rpx;
				}
			}

			.content-wrapper {
				overflow hidden;

				.item-wrapper {
					width 50%;
					padding 32rpx;
					box-sizing border-box;
					float left;

					.cover-image {
						background-size cover;
						width 100%;
						height 180rpx;
						border-radius 8rpx;
						box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.06);
					}

					.item-name {
						margin-top 16rpx;
						font-size 14PX;
						text-align center;
					}
				}

				.doctor-wrapper {
					overflow hidden;
					padding 32rpx;

					.doctor-left {
						float left;
						width 160rpx;

						.doctor-avatar {
							width 100%;
							height 160rpx;
							border-radius 8rpx;
							background-size cover;
						}
					}

					.doctor-right {
						float right;
						width calc(100% - 160rpx);
						box-sizing border-box;
						padding-left 32rpx;
						font-size 14PX;

						.name {
							font-weight bold;
							margin-bottom 16rpx;
						}

						.tag {
							color #666;
							margin-bottom 16rpx;
						}

						.des {
							width 100%;
							line-height 40rpx;
							height 80rpx;
							display -webkit-box;
							-webkit-box-orient: vertical;
							-webkit-line-clamp: 2;
							overflow hidden;
						}
					}
				}
			}
		}

		.fun-wrapper {
			width 100%;
			margin-top 16rpx;
			padding 16rpx;
			box-sizing border-box;

			.fun-title {
				font-size 12PX;
				color #3b71e8;
				padding 0 16rpx;
				font-weight bold;
			}

			.fun-item-wrapper {
				width 100%;
				display flex;
				flex-direction row;
				flex-wrap wrap;

				.fun-item {
					padding-top 32rpx;
					width 25%;
					display flex;
					justify-content center;
					align-items center;
					flex-direction column;

					.item-icon {
						box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.06);
						border-radius 16rpx;
						width 120rpx;
						height 120rpx;
						background-color #3b71e8;
						display flex;
						justify-content center;
						flex-direction column;
						align-items center;

						.iconfont {
							font-size 30PX;
							color: #fff;
						}
					}

					.item-label {
						font-size 14PX;
						margin-top 12rpx;
					}
				}
			}
		}
	}
</style>