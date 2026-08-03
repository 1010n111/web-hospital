<!--
 * @ Author: StephenChen
 * @ Create Time: 2022-02-10 11:01:37
 * @ Modified by: StephenChen
 * @ Modified time: 2022-02-10 12:02:52
 * @ Description: 新冠病毒检测记录(我的预约)
 -->

<template>
  <view class="page-content">
    <!-- 患者选择器 -->
    <u-sticky offset-top="-88">
      <patient-selector
        :patient="patient"
        :dateFrom="dateFrom"
        :dateThru="dateThru"
        @selectedDateFrom="(date) => (dateFrom = date)"
        @selectedDateThru="(date) => (dateThru = date)"
        @selectedPatient="selectedPatient"
        @search="loadRecords"
      />
    </u-sticky>

    <view class="record-list-wrapper">
      <view style="padding: 180rpx" v-if="!records || records.length === 0">
        <u-empty text="抱歉，暂无预约记录" mode="list"></u-empty>
      </view>

      <view class="card" v-for="record in records" :key="record.id">
        <view class="card-item">
          <view class="card-item_title">{{ record.FName || '-' }}</view>
          <!-- <view class="card-item_value">{{ record.status || '-' }}</view> -->
        </view>
        <view class="card-item">
          <view class="card-item_title">{{
            '创建预约时间：' + record.payTime || '-'
          }}</view>
          <view class="card-item_action">
            <u-button
              type="primary"
              size="mini"
              shape="circle"
              @click="showReocrdDetail(record.orderId)"
            >
              查看详情
            </u-button>
          </view>
        </view>
      </view>
    </view>
  </view>
</template>

<script>
import patientSelector from '../../../components/patient-selector/patientSelector.vue';
import dayjs from 'dayjs';

export default {
  components: { patientSelector },
  data() {
    return {
      patient: null,
      dateFrom: dayjs().subtract(1, 'month').format('YYYY-MM-DD'),
      dateThru: dayjs().format('YYYY-MM-DD'),
      records: [],
    };
  },
  onShow() {
    this.loadRecords();
  },
  methods: {
    showReocrdDetail(orderId) {
      const url =
        '/pages/hospital_sub1/covid19Check/payResult?orderId=' + orderId;
      uni.navigateTo({ url });
    },
    selectedPatient(p) {
      this.patient = p;
      this.loadRecords();
    },
    loadRecords() {
      this.$u.api
        .covid19OrderList({
          patientId: (this.patient || {}).id,
          beginDate: this.dateFrom,
          endDate: this.dateThru,
        })
        .then((res) => {
          if (res && res.succeed) {
            let { list, patient } = res.data;
            this.patient = patient;
            this.records = list || [];

            // 无就诊人提醒
            this.$warnPatient(this.patient);
          }
        });
    },
  },
};
</script>

<style lang="stylus" scoped>
.page-content {
  min-height: 100%;
  // background: #ecf5ff;
}
.record-list-wrapper {
   padding 30rpx;
}
.card {
  background: #fff;
  border-radius: 10rpx;
	padding: 30rpx;
	margin-bottom: 30rpx;
}
.card-item {
	display: flex;
	justify-content: space-between;
	padding: 10rpx 0;
}
</style>
