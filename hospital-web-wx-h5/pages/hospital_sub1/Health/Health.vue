<template>
  <view class="container">
    <view class="patient-wrapper">
      <template v-if="patient">
        <view class="patient-info"
          >{{ $handleName(patient.name) }}（{{
            $handleMobile(patient.mobile)
          }}）</view
        >
        <view class="patient-switch-btn" @click="showPatientListSelect()"
          >更换</view
        >
      </template>
      <template v-else>
        <view class="patient-info">暂无就诊人（点击按钮添加就诊人）</view>
        <view class="patient-switch-btn" @click="gotoPatientCreatePage()"
          >添加</view
        >
      </template>
    </view>
    <u-popup v-model="patientListShow" mode="bottom">
      <view class="patient-list-wrapper">
        <view class="title">
          <view class="left-label">选择就诊人</view>
          <view class="right-btn" @click="gotoPatientCreatePage()"
            >+&nbsp;添加就诊人</view
          >
        </view>
        <view
          class="patient-empty"
          v-if="!patientList || patientList.length === 0"
        >
          暂无就诊人，请添加
        </view>
        <view
          class="patient"
          v-for="patient in patientList"
          :key="patient.id"
          @click="patientSelect(patient)"
        >
          <view class="name">
            <text>{{ $handleName(patient.name) }}</text>
            <text class="cardNo">（{{ $handleCardNo(patient.cardNo) }}）</text>
          </view>
        </view>
      </view>
    </u-popup>

    <!-- 体检列表开始 -->
    <scroll-view class="container-list">
      <block
        v-if="list && list.length > 0"
        v-for="(item, index) in list"
        :key="index"
      >
        <view class="report-box" @click="viewPdf(item)">
          <view class="row1">
            <text class="left">{{ item.registerNumber }}</text>
            <text class="right">{{ item.status }}</text>
          </view>
          <view class="row2">
            <text class="left">体检套餐:</text>
            <text class="right">{{ item.packageName }}</text>
          </view>
          <view class="row2">
            <text class="left">体检时间:</text>
            <text class="right">{{ item.examDate }}</text>
          </view>
        </view>
      </block>
      <block v-if="!list || list.length == 0">
        <u-empty text="暂无体检报告" mode="list"></u-empty>
      </block>
    </scroll-view>
  </view>
</template>

<script>
export default {
  data() {
    return {
      list: [],
      patientListShow: false,
      patientList: [],
      patient: null,
    };
  },
  onLoad() {
    //this.fetchData()
  },

  onShow() {
    this.fetchData();
  },
  methods: {
    //获取体检报告列表
    viewPdf(item) {
      if (item && item.pafPath) {
        uni.navigateTo({
          url: '/pages/hospital_sub1/Health/PdfView?pdfPath=' + item.pafPath,
        });
      }
    },
    fetchData() {
      this.$u.api
        .healthReportList({
          patientId: this.patient ? this.patient.id : null,
        })
        .then((res) => {
          uni.stopPullDownRefresh();
          if (res && res.succeed) {
            let { list, patient } = res.data;
            this.list = list || [];
            this.patient = patient;

            // 无就诊人提醒
            this.$warnPatient(this.patient);
          }
          if (!this.list || this.list.length == 0) {
            // uni.showToast({
            //   title: '查询成功, 无数据！',
            //   icon: 'none',
            // });
          }
        })
        .catch((e) => {
          uni.stopPullDownRefresh();
        });
      return;
    },
    showPatientListSelect() {
      this.patientListShow = true;
      this.fetchPatientList();
    },
    fetchPatientList() {
      this.$u.api.patientListAll({}).then((res) => {
        if (res && res.succeed) {
          this.patientList = res.data || [];
        }
      });
    },
    gotoPatientCreatePage() {
      this.patientListShow = false;
      uni.navigateTo({
        url: '/pages/hospital/patientCreate/patientCreate',
      });
    },
    patientSelect(patient) {
      this.patientListShow = false;
      if (!patient) {
        return;
      }
      this.patient = patient;
      this.fetchData();
    },
  },
};
</script>

<style lang="stylus">
.container {
	width: 100%;
	height 100%;
	box-sizing border-box;

	.patient-wrapper {
		width 100%;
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
			float left;
			padding-top: 10rpx;
		}
	}

	.container-list {
		width 100%;
		height 90%;
		box-sizing border-box;

		.report-box {
			display flex;
			flex-direction column;
			height 200rpx;
			background-color #fff;
			border-radius 15rpx;
			margin 20rpx;

			.row1 {
				display flex;
				flex-direction row;
				padding 20rpx 20rpx 0px;

				.left {
					color: #333;
					flex-grow 1;
				}

				.right {
					width 20prx;
					color #999;
				}
			}

			.row2 {
				display flex;
				flex-direction row;
				padding 20rpx 20rpx 0px;

				.left {
					width 180rpx;
					color #666;
				}

				.right {
					width 100%;
					color: #333;
					white-space: nowrap;
					overflow: hidden;
					text-overflow: ellipsis;
				}

			}
		}
	}

	.patient-list-wrapper {
		min-height 700rpx;
		height 700rpx;
		overflow-y scroll;
		padding-bottom 40rpx;
		box-sizing border-box;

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

			background-color #fff &:not(:last-child) {
				border-bottom dashed 1rpx #ddd
			}

			.name {
				font-size 14PX;
			}

			.cardNo {
				font-size 12px;
				color #666;
				display inline-block
			}
		}
	}
}
</style>
