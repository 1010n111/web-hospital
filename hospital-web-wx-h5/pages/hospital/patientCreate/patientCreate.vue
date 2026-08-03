<template>
  <view class="patient-create-page">
    <view class="form-wrapper">
      <u-form
        :model="model"
        :rules="rules"
        ref="uForm"
        :error-type="['message']"
      >
        <u-form-item
          label-width="130"
          label-position="left"
          label="姓名"
          prop="name"
        >
          <u-input
            :border="false"
            :disabled="isAccountCreate"
            placeholder="请输入姓名(必填)"
            v-model="model.name"
            type="text"
          ></u-input>
        </u-form-item>
        <u-form-item
          label-width="130"
          label-position="left"
          label="身份证号"
          prop="cardNo"
        >
          <u-input
            :border="false"
            :disabled="isAccountCreate"
            placeholder="请输入身份证号(必填)"
            v-model="model.cardNo"
            type="text"
          ></u-input>
        </u-form-item>
        <u-form-item
          label-width="130"
          label-position="left"
          label="手机号码"
          prop="mobile"
        >
          <u-input
            :border="false"
            :disabled="isAccountCreate"
            placeholder="请输入手机号(必填)"
            v-model="model.mobile"
            type="number"
          ></u-input>
        </u-form-item>
        <u-form-item
          label-width="130"
          label-position="left"
          label="性别"
          prop="sex"
        >
          <u-input
            type="select"
            :border="false"
            :disabled="isAccountCreate"
            :select-open="sexSheetShow"
            @click="sexSheetShow = true"
            v-model="model.sex"
            placeholder="请选择性别"
          ></u-input>
        </u-form-item>
        <u-form-item
          label-width="130"
          label-position="left"
          label="婚姻状况"
          prop="maritalStatus"
        >
          <u-input
            type="select"
            :border="false"
            :select-open="maritalStatusSheetShow"
            @click="maritalStatusSheetShow = true"
            v-model="model.maritalStatus"
            placeholder="请选择婚姻状况"
          ></u-input>
        </u-form-item>

        <u-form-item
          label-width="130"
          label-position="left"
          label="邮箱"
          prop="email"
        >
          <u-input
            :border="false"
            placeholder="请输入邮箱(选填)"
            v-model="model.email"
            type="text"
          ></u-input>
        </u-form-item>
        <u-form-item
          label-width="130"
          label-position="left"
          label="地址"
          prop="address"
        >
          <u-input
            :border="false"
            placeholder="请输入地址(选填)"
            v-model="model.address"
            type="text"
          ></u-input>
        </u-form-item>

        <u-form-item
          label-position="left"
          label="设置默认"
          prop="isDefault"
          label-width="130"
        >
          <u-switch v-model="model.isDefault" slot="right"></u-switch>
        </u-form-item>

        <view class="submit-btn">
          <u-button type="primary" @click="submit">保存</u-button>
        </view>
      </u-form>
    </view>

    <u-action-sheet
      :list="sexSheetList"
      v-model="sexSheetShow"
      @click="sexSheetCallback"
    ></u-action-sheet>
    <u-action-sheet
      :list="maritalStatusSheetList"
      v-model="maritalStatusSheetShow"
      @click="maritalStatusSheetCallback"
    ></u-action-sheet>
    <u-action-sheet
      :list="patientTypeSheetList"
      v-model="patientTypeSheetShow"
      :cancel-btn="false"
      :mask-close-able="false"
      :safe-area-inset-bottom="true"
      @click="patientTypeSheetCallback"
    ></u-action-sheet>
  </view>
</template>

<script>
import { alipayAuth } from '../../../utils/alipayAuth';

// 身份证校验
const cardNumPattern =
  /^[1-9]\d{5}(18|19|20)\d{2}((0[1-9])|(1[0-2]))(([0-2][1-9])|10|20|30|31)\d{3}[0-9Xx]$/;

export default {
  data() {
    return {
      model: {
        name: '',
        sex: '男',
        cardNo: '',
        mobile: '',
        maritalStatus: '未婚',
        email: '',
        address: '',
        isDefault: false,
      },
      rules: {
        name: [{ required: true, message: '请输入姓名', trigger: 'blur' }],
        cardNo: [
          { required: true, message: '请输入身份证号码', trigger: 'blur' },
          {
            pattern: cardNumPattern,
            message: '请输入合法身份证号码',
            trigger: 'blur',
          },
        ],
        mobile: [
          { required: true, message: '请输入手机号码', trigger: 'blur' },
          {
            len: 11,
            message: '请输入合法手机号码',
            trigger: 'blur',
          },
        ],
      },
      sexSheetList: [{ text: '男' }, { text: '女' }],
      maritalStatusSheetList: [{ text: '已婚' }, { text: '未婚' }],
      patientTypeSheetList: [{ text: '本人' }, { text: '其他' }],

      sexSheetShow: false,
      maritalStatusSheetShow: false,
      patientTypeSheetShow: false,

      isAccountCreate: false, // 是否通过实名信息创建
    };
  },
  watch: {
    // 提取身份证性别
    'model.cardNo': function (cardNo) {
      if (cardNo && cardNumPattern.test(cardNo)) {
        this.model.sex = parseInt(cardNo.slice(-2, -1)) % 2 === 1 ? '男' : '女';
      }
    },
  },
  onReady() {
    this.$refs.uForm.setRules(this.rules);
  },
  onLoad(options) {
    if (options.account) {
      // 通过实名信息创建就诊人
      this.fillPatientInfo(options.account);
    } else {
      //#ifdef MP-ALIPAY
      this.patientTypeSheetShow = true; // 选择创建就诊人类型
      //#endif
    }
  },
  methods: {
    submit() {
      this.$refs.uForm.validate((valid) => {
        if (!valid) {
          return;
        }
        // 验证通过
        this.$u.api
          .patientCreate({
            ...this.model,
            maritalStatus: this.model.maritalStatus === '未婚' ? 0 : 1,
            sex: this.model.sex === '男' ? 0 : 1,
            isDefault: this.model.isDefault ? 1 : 0,
          })
          .then((res) => {
            if (res && res.succeed) {
							// uni.$emit('refresh')
              uni.showModal({
                title: '提示',
                content: '添加就诊人成功！',
                showCancel: false,
                confirmText: '知道了',
                success: () => {
									uni.navigateBack({
										delta: 1,
									});
                },
              });
            } else {
              uni.showModal({
                title: '提示',
                content: res.codeMsg || '添加就诊人失败！',
                showCancel: false,
                confirmText: '知道了',
              });
            }
          })
          .catch(() => {
            uni.showModal({
              title: '提示',
              content: '添加就诊人失败！',
              showCancel: false,
              confirmText: '知道了',
            });
          });
      });
    },
    sexSheetCallback(index) {
      uni.hideKeyboard();
      this.model.sex = this.sexSheetList[index].text;
    },
    maritalStatusSheetCallback(index) {
      uni.hideKeyboard();
      this.model.maritalStatus = this.maritalStatusSheetList[index].text;
    },
    fillPatientInfo(patientInfo) {
      if (!patientInfo) return;
      const { userName, certNo, mobile } = JSON.parse(
        decodeURIComponent(patientInfo),
      );
      this.model = {
        name: userName,
        sex: '男',
        cardNo: certNo,
        mobile: mobile,
        maritalStatus: '未婚',
        email: '',
        address: '',
        isDefault: true,
      };
      this.isAccountCreate = true;
    },
    async patientTypeSheetCallback(index) {
      uni.hideKeyboard();
      //#ifdef MP-ALIPAY
      let accountInfo = {};
      try {
        // 授权
        let scopes = [];
        scopes.push('auth_base'); // 静默授权
        scopes.push('nhsamp'); // 医保信息
        scopes.push('auth_user'); // 用户信息
        scopes.push('hospital_order'); // 通知
        accountInfo = await alipayAuth(this, scopes);
      } catch (error) {
        uni.navigateBack({ delta: 1 });
        return;
      }
      if ('本人' === this.patientTypeSheetList[index].text) {
        // 回填实名信息
        this.fillPatientInfo(encodeURIComponent(JSON.stringify(accountInfo)));
      }
      //#endif
    },
  },
};
</script>

<style lang="stylus">
.patient-create-page {
	.submit-btn {
		margin-top 32rpx
	}
	.form-wrapper {
		width calc(100% - 32rpx)
		margin-left 16rpx
		margin-top 16rpx
		box-shadow 0 0 16rpx 1rpx rgba(0, 0, 0, 0.08)
		border-radius 16rpx
		overflow hidden
		box-sizing border-box
		padding 32rpx
		background-color #fff
	}
}
</style>
