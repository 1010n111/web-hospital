<!--
 * @ Author: StephenChen
 * @ Create Time: 2022-02-10 11:01:37
 * @ Modified by: StephenChen
 * @ Modified time: 2022-02-10 12:03:13
 * @ Description: 新冠病毒检测
 -->

<template>
  <view class="page-content">
    <!-- 菜单 -->
    <view>
      <u-row>
        <u-col v-for="menu in menus" :key="menu.key" :span="12 / menus.length">
          <u-button
            class="menu-button"
            type="primary"
            @click="gotoPage(menu.url)"
          >
            {{ menu.title }}
          </u-button>
        </u-col>
      </u-row>
    </view>

    <!-- 患者选择器 -->
    <patient-selector
      class="patient-picker"
      style="margin-top: 30rpx"
      :patient="patient"
      :datePicker="false"
      @selectedPatient="(p) => (patient = p)"
    />

    <!-- 检测分类 -->
    <view class="card" style="margin-top: 30rpx">
      <u-cell-item
        v-for="category in categories"
        :key="category.FItemId"
        :title="category.FName"
        :label="`￥${(category.FPrice || 0).toFixed(2)}`"
        :arrow="false"
        :label-style="{ color: 'red' }"
        :title-style="{ maxWidth: '72%' }"
        hover-class="none"
      >
        <u-button
          type="primary"
          size="mini"
          shape="circle"
          @click="onSelectedCategory(category)"
        >
          立即预约
        </u-button>
      </u-cell-item>
    </view>

    <!-- 注意事项 -->
    <view class="card" style="margin-top: 30rpx; padding: 30rpx">
      <view class="tips-title">{{ tips.title }}</view>
      <view class="tips-content"> {{ tips.content }} </view>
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
      menus: [
        {
          key: 'record',
          title: '我的预约',
          url: '/pages/hospital_sub1/covid19Check/record',
        },
        {
          key: 'report',
          title: '查看报告',
          url: '/pages/hospital_sub1/covid19Check/report',
        },
      ],
      categories: [
        {
          FCalcFlag: 2,
          FFeeItemID: 'e03dac0c-1334-46d0-a67f-4552c724484a',
          FItemCheckTypeId: 0,
          FItemClassTypeId: 11,
          FItemId: '4c8a3c19-c248-4add-827e-4636e5edf8d1',
          FItemSampleTubeType: 0,
          FItemTypeID: '42b7e921-2a90-4351-8c8f-c2585e58edd1',
          FName: '新型冠状病毒核酸检测',
          FNumber: '0000099',
          FPrice: 30.0,
          FUnit: '次',
          FValid: false,
        },
      ],
      tips: {
        title: '注意事项',
        content: `1、采样时须携带本人身份证或护照，核对信息后方可采样；
2、采样前请清水漱口，2小时内避免进食。
3、采样前30分钟请勿吸烟、勿喝酒、勿嚼口香糖等。
4、在采集口咽拭子时，检测者头向后仰，张口发出“啊”的声音，充分暴露咽喉。采样过程中会出现刺激性干咳、恶心、呕吐等症状，检测者尽量放松、深呼吸。
5、在采集鼻咽拭子前检测者应告知采集人员是否鼻中隔弯曲及鼻腔手术史，过程中可能出现鼻部酸痒感，刺激打喷嚏，可立即用纸巾或手肘遮挡；鼻咽拭子采集后可能出现少量鼻腔出血，一般不需要特殊处理，如出血量较多请及时到医院进行处理。
6、在等待标本采集过程中，一定要正确佩戴口罩，保持人与人一米以上距离，切忌拥挤扎堆。听从工作人员的安排。
7、采样后立即离开采集地点，避免在采集地点周围吐痰呕吐。
8、通常情况下，核酸检测结果自检测报告出具之日起7天有效（具体以当地规定为准），请合理安排预约时间；`,
      },
    };
  },
  onShow() {
    // this.checkArchive();
    this.loadCategories();
  },
  methods: {
    checkArchive() {
      this.$u.api.archiveCheck().then((res) => {
        if (res && res.succeed) {
          /// 尚未建档
          if (!!!res.data) {
            this.gotoPage('/pages/hospital/patientCreate/patientCreate');
          }
        }
      });
    },
    loadCategories() {
      this.$u.api.covid19Categories().then((res) => {
        if (res && res.succeed) {
          var { list, patient } = res.data;
          list = list.filter((item) => {
            return item.FName === '新型冠状病毒核酸检测（卡点）';
          });
          list = JSON.parse(
            JSON.stringify(list || []).replace(/（卡点）/g, ''),
          );
          this.categories = list || [];
          this.patient = patient;

          // 无就诊人提醒
          this.$warnPatient(this.patient);
        }
      });
    },
    onSelectedCategory(category) {
      if (this.patient == null) {
        uni.showToast({
          icon: 'none',
          title: '请先选择就诊人',
        });
        return;
      }
      this.gotoPage('/pages/hospital_sub1/covid19Check/payOrder', {
        ...category,
        patientId: this.patient.id,
      });
      // //直接调用挂号接口 也可以 根据时间生成一个订单编号
      // var time = new Date();
      // var need = time.getTime();
      // var build = Math.round(Math.random() * (100 - 1) + 1);
      // this.$u.api
      //   .registCovid19Order({
      //     patientId: this.patient.id,
      //     FItemId: category.FItemId,
      //     FFeeItemID: category.FFeeItemID,
      //     orderId: need + build,
      //   })
      //   .then((res) => {
      //     if (res && res.succeed) {
      //       var { patientMZNo, registerId } = res.data;
      //       uni.showToast({
      //         title: '预约成功！',
      //         duration: 2000,
      //       });
      //     }
      //   });
    },
    gotoPage(url, params) {
      if (!url) return;
      if (params) {
        uni.navigateTo({ url: url + '?params=' + JSON.stringify(params) });
      } else {
        uni.navigateTo({ url });
      }
    },
  },
};
</script>

<style lang="stylus" scoped>
.page-content {
  min-height: 100%;
  padding 30rpx;
}
.card {
  background: #fff;
  border-radius: 10rpx;
}

.u-row {
  margin-left: -10rpx;
  margin-right: -10rpx;
}
.menu-button {
  height: 100rpx;
}

.patient-picker {
  border-radius: 10rpx;
}

.tips-title {
  color: black;
  font-weight: bold;
  font-size: 1.1em;
  margin-bottom: 10rpx;
}
.tips-title:before {
  content: "";
  border-left: 10rpx solid #3b71e8;
  margin-right: 10rpx;
}
.tips-content {
  white-space: pre-wrap;
}
</style>
