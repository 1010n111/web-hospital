<!--
 * @ Author: StephenChen
 * @ Create Time: 2022-06-02 22:32:46
 * @ Modified by: StephenChen
 * @ Modified time: 2022-06-02 22:36:32
 * @ Description: 检查报告
 -->

<template>
  <view class="page-content"
    ><!-- 患者选择器 -->
    <u-sticky offset-top="-88">
      <patient-selector
        :patient="patient"
        :datePicker="false"
        @selectedPatient="selectedPatient"
        @search="fetchData"
      />
    </u-sticky>

    <!-- 报告列表 -->
    <view class="check-list-wrapper">
      <view style="padding: 180rpx" v-if="!reports || reports.length === 0">
        <u-empty text="抱歉，暂无检查报告数据" mode="list"></u-empty>
      </view>

      <view class="card" v-for="(report, i) in reports" :key="i">
        <view v-for="(item, j) in report.details" :key="j">
          <view
            v-if="!!item.inline || !!report.isFull"
            class="report-item card-item"
            :class="[!!item.inline ? 'card-item-inline' : '']"
          >
            <view class="report-item_title">{{ item.title || '-' }}</view>
            <view class="report-item_value">{{ item.value || '-' }}</view>
          </view>
        </view>
        <view class="detail-btn">
          <u-button
            type="primary"
            size="mini"
            shape="circle"
            @click="showReportDetail(report.studyInsUID)"
          >
            查看详情
          </u-button>
        </view>
        <view class="arrow" @click="() => showFull(i, !!report.isFull)">
          <u-icon
            color="#3b71e8"
            label-color="#3b71e8"
            label-size="26"
            :name="!!report.isFull ? 'arrow-up' : 'arrow-down'"
            :label="!!report.isFull ? '收起' : '展开'"
          />
        </view>
      </view>
    </view>
  </view>
</template>

<script>
import patientSelector from '../../../components/patient-selector/patientSelector.vue';

export default {
  components: { patientSelector },
  data() {
    return {
      patient: null,
      reports: [],
    };
  },
  onShow() {
    this.fetchPatientList().then(() => this.fetchData());
  },
  methods: {
    showReportDetail(id) {
      const url = '/pages/hospital_sub1/clouldCheckReport/detail?id=' + id;
      uni.navigateTo({ url });
    },
    showFull(index, isFull) {
      if (
        !this.reports ||
        !this.reports.length ||
        this.reports.length < index + 1
      ) {
        return;
      }
      const temp = this.reports[index];
      temp.isFull = !isFull;
      this.$set(this.reports, index, temp);
    },
    selectedPatient(p) {
      this.patient = p;
      this.fetchData();
    },
    fetchPatientList() {
      return new Promise((resolve, reject) => {
        this.$u.api
          .patientListAll({})
          .then((res) => {
            if (res && res.succeed && res.data && res.data.length) {
              this.patient = (res.data || []).find(
                (item) => item.isDefault === 1,
              );
              if (!this.patient) this.patient = res.data[0];

              // 无就诊人提醒
              this.$warnPatient(this.patient);

              return resolve();
            } else {
              return reject();
            }
          })
          .catch(() => reject());
      });
    },
    fetchData() {
      this.$u.api
        .clouldCheckReportList({ patientId: (this.patient || {}).id })
        .then((res) => {
          if (res && res.succeed) {
            const list = res.data || [];
            this.reports = list.map((item) => {
              const details = [
                { title: '患者姓名：', inline: true, value: item.patientName },
                {
                  title: '患者手机号码：',
                  inline: true,
                  value: item.patientPhone,
                },
                { title: '检查日期：', inline: true, value: item.checkDate },
                { title: '状态：', inline: true, value: item.status },
                // { title: '影像描述：', value: item.contentOne },
                { title: '影像所见：', value: item.contentTwo },
                { title: '影像建议：', value: item.contentThree },
                // { title: '影像号：', value: item.studyInsUID },
                { title: '影像所见：', value: item.contentTwo },
                { title: '影像建议：', value: item.contentThree },
              ];
              return { details, ...item };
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
}
.check-list-wrapper {
   padding 30rpx;
}

.card {
  background: #fff;
  border-radius: 10rpx;
	padding: 30rpx;
	margin-bottom: 30rpx;
  position: relative;
}
.card-item {
	padding: 10rpx 0;
}
.card-item-inline {
  display: flex;
}

.report-item_title {
  line-height: 1.7em;
}
.report-item_value {
	color: gray;
  white-space: pre-wrap;
  word-break:break-all;
}

.detail-btn {
  position: absolute;
  right: 40rpx;
  top: 40rpx;
}

.arrow {
  display: flex;
  justify-content: center;
  align-items: center;
  padding: 10px;
}
</style>
