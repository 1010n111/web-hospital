<template>
  <view class="doctor-detail-by-more-page">
    <template v-if="pageInit">
      <view class="detail-wrapper">
        <view
          class="avator"
          :style="{ backgroundImage: 'url(' + doctor.imageUrl + ')' }"
        ></view>
        <view class="info-wrapper">
          <view class="name"
            >{{ doctor.doctorName }}（{{ doctor.professionalTitle }}）</view
          >
          <view class="tags">{{ department.deptName }}</view>
        </view>
        <view class="">
          <u-button
            v-if="!doctorFollowed"
            size="mini"
            type="primary"
            @click="followDoctor"
            >关注</u-button
          >
          <u-button v-else size="mini" type="error" @click="unFollowDoctor"
            >取消关注</u-button
          >
        </view>
      </view>

      <view class="swiper-wrapper">
        <view class="swiper-title">选择预约时间</view>
        <swiper
          class="my-swiper"
          :indicator-dots="indicatorDots"
          :autoplay="autoplay"
        >
          <swiper-item>
            <view class="swiper-item">
              <view class="title-row">
                <view class="title-col">
                  <view>排班</view>
                  <view>时间</view>
                </view>
                <view class="title-col" v-for="day in days" :key="day.date">
                  <view class="day">{{ day.date }}</view>
                  <view class="week">({{ day.week }})</view>
                </view>
              </view>
              <view class="data-row">
                <view class="data-col">上午</view>
                <view
                  v-for="day in days"
                  :key="day.date"
                  @click="selectedInfoChange(day, 0)"
                  :class="[
                    'data-col',
                    hasAvailableSchedule(day.infos[0]) ? null : 'empty',
                    selectedDay &&
                    selectedDay.date === day.date &&
                    selectedDayType === 0
                      ? 'active'
                      : null,
                  ]"
                >
                  <view class="appoint" v-if="hasAvailableSchedule(day.infos[0])"
                    >预约</view
                  >
                  <view class="appoint disabled" v-else>无号</view>
                </view>
              </view>
              <view class="data-row">
                <view class="data-col">下午</view>
                <view
                  v-for="day in days"
                  :key="day.date"
                  @click="selectedInfoChange(day, 1)"
                  :class="[
                    'data-col',
                    hasAvailableSchedule(day.infos[1]) ? null : 'empty',
                    selectedDay &&
                    selectedDay.date === day.date &&
                    selectedDayType === 1
                      ? 'active'
                      : null,
                  ]"
                >
                  <view class="appoint" v-if="hasAvailableSchedule(day.infos[1])"
                    >预约</view
                  >
                  <view class="appoint disabled" v-else>无号</view>
                </view>
              </view>
            </view>
          </swiper-item>
        </swiper>

        <template v-if="selectedInfo">
          <view class="time-title"
            >{{ selectedDay.dateDetail }}（{{ selectedDay.week }},
            {{ dayTypeMap[selectedDayType] }}）</view
          >
          <view class="time-wrapper">
            <view
              class="time-item"
              v-for="detail in selectedInfo.details"
              :key="detail.id"
              @click="gotoAppointConfirm(detail)"
            >
              <view class="time-label">{{ detail.beginTimeDisplay }}-{{ detail.endTimeDisplay }}</view>
              <view class="time-qty">剩余：{{ detail.allowQuantity }}</view>
            </view>
          </view>
        </template>
      </view>
    </template>
    <view class="loading-wrapper" v-else>数据加载中...</view>
  </view>
</template>

<script>
import dayjs from 'dayjs';
export default {
  data() {
    return {
      indicatorDots: false,
      autoplay: false,
      doctorFollowed: false,

      show: false,
      mode: 'bottom',
      mask: true,
      closeable: true,
      closeIconPos: 'top-right',

      doctorId: null,
      pageInit: false,

      doctor: null,
      department: null,
      days: [],
      selectedInfo: null,
      selectedDay: null,
      selectedDayType: null,
      dayTypeMap: {
        0: '上午',
        1: '下午',
        2: '晚上',
      },
    };
  },
  methods: {
    unFollowDoctor() {
      this.$u.api
        .doctorFollowCancel({
          doctorId: this.doctorId,
        })
        .then((res) => {
          if (res && res.succeed) {
            uni.showModal({
              title: '提示',
              content: '取消关注医生成功！',
              confirmText: '确定',
              showCancel: false,
              success: () => {
                this.doctorFollowed = false;
              },
            });
          }
        });
    },
    followDoctor() {
      this.$u.api
        .doctorFollow({
          doctorId: this.doctorId,
        })
        .then((res) => {
          if (res && res.succeed) {
            uni.showModal({
              title: '提示',
              content: '关注医生成功！',
              confirmText: '确定',
              showCancel: false,
              success: () => {
                this.doctorFollowed = true;
              },
            });
          }
        });
    },
    selectedInfoChange(day, type) {
      let { infos = [] } = day || {};
      if (!infos || infos.length <= 0) {
        this.selectedInfo = null;
        this.selectedDay = null;
        this.selectedDayType = null;
        return;
      }
      let info = infos[type];
      let details = this.getAvailableDetails(info);
      if (details.length > 0) {
        this.selectedInfo = Object.assign({}, info, { details });
        this.selectedDay = day;
        this.selectedDayType = type;
      } else {
        this.selectedInfo = null;
        this.selectedDay = null;
        this.selectedDayType = null;
      }
    },
    hasAvailableSchedule(info) {
      return this.getAvailableDetails(info).length > 0;
    },
    getAvailableDetails(info) {
      let { details = [] } = info || {};
      if (!Array.isArray(details)) {
        return [];
      }
      return details.filter((detail) => Number(detail && detail.allowQuantity) > 0);
    },
    gotoAppointConfirm(scheduleDetail) {
      if (!scheduleDetail) {
        return;
      }
	  console.log("选中挂号时间段-", scheduleDetail)
	  //TODO 判断挂号时间是否过了，如果过了，不能挂号！
	  var endTimeStr = scheduleDetail.endTime;
	  console.log("selectedDay=", this.selectedDay);
	  console.log("endTimeStr=", endTimeStr);
	  var end = dayjs(this.selectedDay.dateDetail + " " + endTimeStr, 'YYYY-MM-DD HH:mm');
	  var isBefore = dayjs().isBefore(end, 'm');
	  console.log("isBefore=" + isBefore); 
	  
	  if(isBefore){
		  //相差时间，以分钟为单位
		  var diff = end.diff(dayjs(), 'm');
		  console.log("diff=", diff)
		  if(diff < 30){
			  //时间已经过去了
			  this.$u.toast('截止时间小于30分钟！')
		  }else{
			uni.navigateTo({
			  url:
			    '/pages/hospital/appointmentConfirm/appointmentConfirm?scheduleDetailId=' +
			    scheduleDetail.id,
			});
		  }
	  }else{
		  //时间已经过去了
		  this.$u.toast('截止挂号时间已过！')
	  }
      
    },
	
    selectTimeHandle() {
      this.show = true;
    },
    submit() {
      this.show = false;
    },
    fetchData() {
      if (!this.doctorId) {
        return;
      }
      this.$u.api
        .doctorDetailMore({
          id: this.doctorId,
        })
        .then((res) => {
          if (res && res.succeed) {
            this.doctor = res.data.doctor;
            this.department = res.data.department;
            this.days = res.data.days;
            this.selectedInfo = null;
            this.selectedDay = null;
            this.doctorFollowed = res.data.follow;

            this.pageInit = true;
          }
        });
    },
  },
  onLoad(options) {
    let { doctorId } = options || {};
    this.doctorId = doctorId;
  },
  mounted() {
    if (!this.pageInit) {
      this.fetchData();
    }
  },
};
</script>

<style lang="stylus">
.doctor-detail-by-more-page {
	height 100%
	min-height 100%
	background-color #f6f6f6
	.loading-wrapper {
		height 750rpx
		line-height 750rpx
		text-align center
	}
	.time-wrapper {
		overflow: hidden;
		border-top: solid 1rpx #ddd;
		border-left: solid 1rpx #ddd;
		.time-item {
			float: left;
			width: 33.3%;
			font-size: 13PX;
			border-bottom: solid 1rpx #ddd;
			border-right: solid 1rpx #ddd;
			text-align: center;
			padding: 26rpx 0;
		}
	}
	.swiper-wrapper {
		margin: 32rpx 0
		padding-bottom: 32rpx;
		background-color #fff
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
	}
	.time-title, .swiper-title {
		font-size: 14PX;
		padding 32rpx;
	}
	.my-swiper {
		height 280rpx
		.swiper-item {
			height 100%
			border: solid 2rpx #ddd;
			box-sizing border-box;
			overflow hidden;
			display flex
			flex-direction column
		}
		.title-row, .data-row {
			width: 100%;
			border-bottom: solid 1rpx #ddd;
			overflow: hidden;
			display flex
			box-sizing border-box
		}
		.data-row {
			flex 1
			background-color: #ffffff;
		}
		.title-row {
			flex 1
			background-color: #F0F0F0;
			.week {
				font-size: 11PX;
				color: #666;
			}
			.day {

			}
		}
		.data-row:last-child {
			border-bottom: none;
		}
		.data-col, .title-col {
			width: 12.5%;
			height 100%
			display: flex;
			flex-direction: column;
			justify-content: center;
			align-items: center;
			padding: 0;
			box-sizing border-box;
			font-size: 12PX;
			&:first-child {
				width: 12%
				background-color: #F0F0F0;
			}
			&:not(:last-child) {
				border-right: solid 1rpx #ddd;
			}
			.appoint {
				color #3b71e8
				&.disabled {
					color #999
				}
			}
			&.empty {
				background-color #f6f6f6;
				color #999;
			}
			&.active {
				background-color: #3b71e8;
				color: #fff;
				.appoint {
					color #fff
				}
			}
		}
	}

	.confirm-wrapper {
		padding 32rpx
	}
	.confirm-title {
		padding 32rpx
	}
	.confirm-info-wrapper {
		margin-bottom 32rpx
		.label {
			color #666
			font-size 12PX
			font-weight bold
			margin-bottom 8rpx
		}
	}

	.detail-wrapper {
		height 164rpx
		padding 32rpx
		display flex
		justify-content center
		align-items center
		background-color #fff
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		position relative
		.avator {
			width 100rpx
			height 100rpx
			border-radius 50%
			overflow hidden
			background-size cover
			background-repeat no-repeat
			box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		}
		.info-wrapper {
			flex 1
			padding-left 32rpx
			.name {
				font-size 14PX
			}
			.tags {
				font-size 14PX
				margin-top 8rpx
				color #666
			}
		}
	}
}
</style>
