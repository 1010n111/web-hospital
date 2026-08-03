<template>
  <view class="page-content">
    <u-sticky offset-top="-88">
      <!-- 患者选择器 -->
      <patient-selector
        :patient="patient"
        :dateFrom="dateFrom"
        :dateThru="dateThru"
        @selectedDateFrom="(date) => (dateFrom = date)"
        @selectedDateThru="(date) => (dateThru = date)"
        @selectedPatient="selectedPatient"
        @search="loadRecords"
      />
      <!-- 总金额 -->
      <u-card margin="0">
        <view class="total-header" slot="head">
          <u-icon name="info-circle-fill" color="red" size="40"></u-icon>
          <span class="total-header__title">注意：仅支持查看在院患者信息</span>
        </view>
        <view class="total-amount" slot="body">
          <view class="total-amount__title">花费总金额</view>
          <view class="total-amount__price">
            ¥{{ ((inHospitalInfo || {}).totalFee || 0).toFixed(2) }}
          </view>
        </view>
      </u-card>
      <u-line color="#3b71e8" />
    </u-sticky>

    <!-- 清单明细 -->
    <u-table class="table-list">
      <u-tr>
        <u-th width="40%">项目名称</u-th>
        <u-th>单价(元)</u-th>
        <u-th>数量/单位</u-th>
        <u-th>金额(元)</u-th>
      </u-tr>
      <u-tr v-for="(row, index) in list" :key="index">
        <u-td width="40%">{{ row.itemName || '-' }}</u-td>
        <u-td>{{ (row.itemPrice || 0).toFixed(2) }}</u-td>
        <u-td>{{ (row.count || '-') + '/' + (row.itemUnit || '-') }}</u-td>
        <u-td>{{ (row.totalFee || 0).toFixed(2) }}</u-td>
      </u-tr>
    </u-table>

    <view style="padding: 180rpx" v-if="!list || list.length === 0">
      <u-empty text="抱歉，暂无清单明显" mode="list"></u-empty>
    </view>
  </view>
</template>

<script>
import patientSelector from '../../../components/patient-selector/patientSelector.vue';
import dayjs from 'dayjs';
import { reportCmPV_YL } from '../../../utils/cloudMonitorHelper';
const monitor = require('../../../utils/alipayLogger.js');

export default {
  components: { patientSelector },
  data() {
    return {
      patient: null,
      dateFrom: dayjs().subtract(1, 'month').format('YYYY-MM-DD'),
      dateThru: dayjs().format('YYYY-MM-DD'),
      inHospitalInfo: null,
      list: [],
    };
  },
  onLoad(options) {
    reportCmPV_YL({ title: '住院清单查询', options });
    monitor.api({
      api: '住院清单查询',
      success: true,
      c1: 'taSR_YL',
      time: 200,
    });
  },
  onShow() {
    this.loadRecords();
  },
  methods: {
    selectedPatient(p) {
      this.patient = p;
      this.loadRecords();
    },
    loadRecords() {
      this.$u.api
        .inpatientList({
          patientId: (this.patient || {}).id,
          beginDate: this.dateFrom,
          endDate: this.dateThru,
        })
        .then((res) => {
          if (res && res.succeed) {
            let { data, patient, inHospitalInfo } = res.data;
            this.patient = patient;
            this.inHospitalInfo = inHospitalInfo;
            this.list = data;

            // 无就诊人提醒
            this.$warnPatient(this.patient);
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
}

.total-header {
  display: flex;
  align-items: center;
}
.total-header__title {
  margin-left: 10rpx;
}

.total-amount {
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
}
.total-amount__title {
  font-size: 1.2em;
}
.total-amount__price {
  font-size: 2em;
  color: #FBB204;
  margin-top: 20rpx;
}

/deep/ .u-td{
  height: inherit !important;
}
</style>
