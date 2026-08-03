<!--
 * @ Author: StephenChen
 * @ Create Time: 2022-02-10 11:01:37
 * @ Modified by: StephenChen
 * @ Modified time: 2022-02-10 12:02:41
 * @ Description: 新冠病毒检测报告(查看报告)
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
        @search="fetchData"
      />
    </u-sticky>

    <!-- 报告列表 -->
    <view class="check-list-wrapper">
      <view style="padding: 180rpx" v-if="!reports || reports.length === 0">
        <u-empty text="抱歉，暂无检查报告数据" mode="list"></u-empty>
      </view>

      <view class="card" v-for="report in reports" :key="report.inspectId">
        <view class="report-title card-item">
          <view class="report-title_name">{{
            (patient || {}).name || '-'
          }}</view>
          <!-- <view class="report-title_action">
            <u-button
              type="primary"
              size="mini"
              shape="circle"
              @click="showReportDetail(report.inspectId)"
            >
              查看详细报告
            </u-button>
          </view> -->
        </view>

        <!-- 检查信息 -->
        <view
          class="report-item card-item"
          v-for="item in report.items"
          :key="item.id"
        >
          <view class="report-item_title">{{ item.title }}</view>
          <view class="report-item_value">
            {{ item.value || '-' }}
          </view>
        </view>

        <!-- 检查结果 -->
        <view class="report-result_header">
          <view>检验项目</view>
          <view>结果</view>
        </view>
        <u-line></u-line>
        <view
          class="report-item card-item"
          v-for="item in report.detailList"
          :key="item.resultId"
        >
          <view class="report-item_title">{{ item.itemName }}</view>
          <view
            class="report-item_value"
            :style="
              (item.result || '').indexOf('阴') !== -1
                ? 'color: green'
                : (item.result || '').indexOf('阳') !== -1
                ? 'color: red'
                : ''
            "
          >
            {{ item.result || '-' }}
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
      reports: [],
    };
  },
  onShow() {
    this.fetchData();
  },
  methods: {
    showReportDetail(id) {
      const url = '/pages/hospital_sub1/covid19Check/reportDetail?id=' + id;
      uni.navigateTo({ url });
    },
    selectedPatient(p) {
      this.patient = p;
      this.fetchData();
    },
    fetchData() {
      this.$u.api
        .covid19ResultList({
          patientId: (this.patient || {}).id,
          beginDate: this.dateFrom,
          endDate: this.dateThru,
        })
        .then((res) => {
          if (res && res.succeed) {
            let { list, patient } = res.data;
            this.patient = patient;

            // 无就诊人提醒
            this.$warnPatient(this.patient);

            this.reports = (list || []).map((item) => {
              const _result = item;
              const _details = [
                {
                  id: 'cardNo',
                  title: '身份证',
                  value: item.cardNo,
                },
                {
                  id: 'inspectTime',
                  title: '接收时间',
                  value: item.inspectTime,
                },
                {
                  id: 'examTime',
                  title: '检验时间',
                  value: item.examTime,
                },
                {
                  id: 'orgName',
                  title: '检验机构',
                  value: item.orgName,
                },
              ];
              _result.items = _details;
              return _result;
            });
          }
        })
        .catch((err) => {
          console.log(err);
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

.check-list-wrapper {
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

.report-title {
	font-weight: bold;
	color: black;
	font-size: 1.2em;
}
.report-item_value {
	color: gray;
}

.report-result_header {
  margin-top: 30rpx;
  display: flex;
	justify-content: space-between;
	padding: 10rpx 0;
  	color: gray;
}
</style>
