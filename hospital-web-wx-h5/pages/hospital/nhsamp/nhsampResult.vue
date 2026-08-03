<!--
 * @ Author: StephenChen
 * @ Create Time: 2022-12-25 21:19:11
 * @ Modified by: StephenChen
 * @ Modified time: 2022-12-26 11:55:23
 * @ Description: 支付宝医保卡支付结果页面
 -->

<template>
  <div>
    <div class="result-header">
      <div class="result-header-content">
        <u-cell-item
          title="就医费用支付成功"
          hover-class="none"
          :value="`¥${(feeSumamt || 0).toFixed(2)}`"
          :arrow="false"
          :border-top="false"
          :border-bottom="false"
          :border-gap="false"
          :title-style="{ fontSize: '36rpx', fontWeight: 'bold' }"
          :value-style="{ fontSize: '36rpx', fontWeight: 'bold' }"
        />
      </div>
    </div>

    <div class="result-content">
      <div class="title">支付账单明细</div>
      <div class="content">
        <div
          :class="{
            'u-border-bottom': index === 0 && items.length > 1,
            'u-border-top': index === items.length - 1 && items.length > 2,
          }"
          v-for="(item, index) in items"
        >
          <u-cell-item
            class="content-list__item"
            hover-class="none"
            :key="index"
            :title="item.title"
            :value="item.value"
            :arrow="false"
            :border-top="false"
            :border-bottom="false"
            :border-gap="false"
            :title-style="{
              fontWeight:
                index === 0 || index === items.length - 1 ? 'bold' : 'normal',
              fontSize:
                index === 0 || index === items.length - 1 ? '34rpx' : '',
            }"
            :value-style="{
              fontWeight:
                index === 0 || index === items.length - 1 ? 'bold' : 'normal',
              fontSize:
                index === 0 || index === items.length - 1 ? '34rpx' : '',
            }"
          />
        </div>
      </div>
    </div>

    <div class="nav-content">
      <div class="title">指引信息</div>
      <div class="content">
        <u-cell-item
          :title="navInfo && navInfo.length ? navInfo : '暂无信息'"
          :title-style="{
            whiteSpace: 'pre-wrap',
          }"
          :arrow="false"
          :border-top="false"
          :border-bottom="false"
        />
      </div>
    </div>

    <div class="result-footer">
      <u-button type="primary" @click="goBack">完成</u-button>
    </div>
  </div>
</template>

<script>
const orderDetailApiMaps = {
  outpatientRecordPayment: 'outpatientPayOrderDetail',
  registerRecordCreate: 'registerPayOrderDetail',
  registerRecordRepay: 'registerPayOrderDetail',
};

export default {
  data() {
    return {
      prePayApiName: null,
      prePayParams: null,
      nhsampResultCode: null, // SUCCESS-授权成功，CHANNEL_UNAUTH-渠道未授权，CANCEL_AUTH-用户取消授权
      feeSumamt: 0, // 费用总额
      items: [
        { key: 'feeSumamt', title: '医保支付总金额', value: '0.00元' },
        { key: 'psnAcctPay', title: '医保个人账户支付金额', value: '0.00元' },
        { key: 'fundPay', title: '医保统筹基金支付金额', value: '0.00元' },
        // { key: 'other', title: '医保其他报销支付金额', value: '0.00元' },
        { key: 'payAmount', title: '自费支付金额', value: '0.00元' },
      ],
      payOrderInfo: {},
      navInfo:
        '1、支付成功后，在小程序缴费记录可查询缴费订单或明细\n2、取药请持电子就诊卡二维码（取药单）到一楼取药窗口\n3、检查报告可通过小程序查询，打印请到自助机打印\n4、如遇异常或需退费，请联系人工窗口或者导医进行咨询', // 指引信息
      registerId: '', // 用于获取指引信息
      registerRecordId: '',
    };
  },
  onLoad(options) {
    const { api, params, resultCode, registerId, registerRecordId } =
      options || {};
    console.log('result page options:', JSON.stringify(options));
    this.nhsampResultCode = resultCode;
    this.prePayApiName = api;
    this.prePayParams = JSON.parse(params || '{}') || {};
    this.registerId = registerId;
    this.registerRecordId = registerRecordId;
  },
  onShow() {
    if (!Object.keys(this.payOrderInfo || {}).length) {
      this.fetchData();
    }
  },
  methods: {
    async fetchData() {
      try {
        console.log(
          '获取订单：',
          JSON.stringify({
            prePayApiName: this.prePayApiName,
            registerId: this.registerId,
            registerRecordId: this.registerRecordId,
          }),
        );
        if (!this.registerId && !this.registerRecordId) {
          throw new Error('获取订单结果失败，请重试');
        }

        uni.showLoading({ title: '请稍后...' });

        const apiName = orderDetailApiMaps[this.prePayApiName || ''];
        console.log('获取订单地址：', apiName);
        if (!apiName) {
          throw new Error('获取订单结果失败，请重试');
        }
        const res = await this.$u.api[apiName]({
          registerId: this.registerId,
          registerRecordId: this.registerRecordId,
        });
        if (!(res || {}).succeed) throw new Error('获取订单结果失败，请重试');
        this.payOrderInfo = (res || {}).data || {};
        console.log('获取订单结果：', JSON.stringify(this.payOrderInfo));

        // 获取指引信息
        // this.fetchNavInfo();

        // 设置订单信息
        // const { alipayOrderResult = {}, payRecord = {} } = this.payOrderInfo;
        // this.hospitalName = alipayOrderResult.hospitalName;
        // if ('SUCCESS' === this.nhsampResultCode) {
        //   // 医保支付
        //   const order = alipayOrderResult.commerceMedicalResult || {};
        //   this.feeSumamt = order.feeSumamt;
        //   this.items.map(
        //     (i) => (i.value = (order[i.key] || 0).toFixed(2) + '元'),
        //   );
        //   this.items = [...this.items];
        // } else {
        //   // 非医保支付
        //   this.feeSumamt = payRecord.payAmount;
        //   this.items = [
        //     {
        //       key: 'ownPayAmt',
        //       title: '支付总金额',
        //       value: (payRecord.payAmount || 0).toFixed(2) + '元',
        //     },
        //   ];
        // }
        this.feeSumamt = this.payOrderInfo.feeSumamt;
        this.items.map(
          (i) => (i.value = (this.payOrderInfo[i.key] || 0).toFixed(2) + '元'),
        );
        this.items = [...this.items];
      } catch (error) {
        uni.showModal({
          title: '提示',
          content: (error || {}).message || '遇到意外错误，请重试',
          confirmText: '重试',
          success: (res) => {
            if (res.confirm) {
              this.fetchData();
            } else {
              this.goBack();
            }
          },
        });
      } finally {
        uni.hideLoading();
      }
    },
    fetchNavInfo() {
      this.$u.api
        .orderNavInfo({
          registerId: this.registerId,
          registerRecordId: this.registerRecordId,
        })
        .then((res) => {
          if (res && res.succeed) {
            this.navInfo = ((res || {}).data || {}).message;
          }
        });
    },
    goBack() {
      uni.reLaunch({ url: '/pages/hospital/home/home' });
    },
  },
};
</script>

<style lang="scss" scoped>
.result-header {
  background: #3b71e8;
  padding: 30rpx;

  .result-header-content {
    background: white;
    border-radius: 20rpx;
    padding: 20rpx;
  }
}

.result-content,
.nav-content {
  .title {
    margin: 30rpx 30rpx 20rpx 30rpx;
    color: gray;
  }
  .content {
    background: white;
    border-radius: 20rpx;
    margin: 0 30rpx 30rpx 30rpx;
    padding: 20rpx;
  }
}

.nav-content {
  margin-top: 40rpx;
}

.result-footer {
  position: absolute;
  left: 25rpx;
  right: 25rpx;
  bottom: 25rpx;
}
</style>
