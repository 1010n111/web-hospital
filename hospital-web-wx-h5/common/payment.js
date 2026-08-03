/**
 * @ Author: StephenChen
 * @ Create Time: 2022-12-16 10:48:28
 * @ Modified by: StephenChen
 * @ Modified time: 2022-12-16 11:14:11
 * @ Description: 支付封装
 */

import { wxPayment } from './wxh5payment.js';
import { alipayAuth } from '../utils/alipayAuth';

export const paymentMixin = {
  data() {
    return {
      aliNhsamp: getApp().globalData.aliNhsamp || false, // 是否开启支付宝医保支付，若 false 则 全局关闭 医保支付
      appId: (
        ((uni.getAccountInfoSync && uni.getAccountInfoSync()) || {})
          .miniProgram || {}
      ).appId, // APPID
    };
  },
  onLoad(options) {
    // console.log('onLoad---->>>', options);
  },
  methods: {
    /**
     * 通用支付方法
     * 支持类型：微信、微信公众号、支付宝、支付宝医保
     * 支持方式：支付宝可选择 医保支付 或 自费支付 方式
     *
     * 注意：
     * 开启支付宝医保支付选择时，若用户选择了 自费支付 需再次调用该方法以普通方式支付
     *
     * 参数说明：
     * nhsamp 是否启用支付宝医保支付选项，前提是 aliNhsamp 开启
     * prePayApiName 医保预支付接口名称
     * prePayParams 医保预支付接口入参
     * mfrstre 医保支付后是否需要收集蚂蚁森林能量
     */
    payment({
      params = {},
      nhsamp = false,
      prePayApiName,
      prePayParams = {},
      mfrstre = false,
    }) {
      return new Promise((resolve, reject) => {
        //#ifdef MP-WEIXIN
        this._wechatPay(params).then(resolve).catch(reject);
        //#endif

        //#ifdef MP-ALIPAY
        if (this.aliNhsamp && nhsamp) {
          // 医保支付选项
          this._alipayTypeSelected()
            .then((index) => {
              if (index === 0) {
                // 医保支付授权
                this._alipayNhsampAuth({ prePayApiName, prePayParams, mfrstre })
                  .then(resolve)
                  .catch(reject);
              } else if (index === 1) {
                // 自费支付，等待外部再次调用
                resolve();
              }
            })
            .catch(reject);
        } else {
          // 直接非医保支付
          this._alipay(params).then(resolve).catch(reject);
        }
        //#endif

        //#ifdef H5
        wxPayment(this, params, resolve, reject);
        //#endif
      });
    },

    /// 微信支付
    _wechatPay(params) {
      return new Promise((resolve, reject) => {
        uni
          .requestPayment({ ...params })
          .then((payRes) => {
            if (payRes && payRes.errMsg === 'requestPayment:ok') {
              resolve(payRes);
            } else {
              reject(payRes);
            }
          })
          .catch((error) => {
            reject(error);
          });
      });
    },

    /// 选择支付宝支付方式
    _alipayTypeSelected() {
      return new Promise((resolve, reject) => {
        uni.showActionSheet({
          title: '请选择支付方式',
          itemList: ['医保支付', '自费支付'],
          success: ({ tapIndex }) => {
            if (tapIndex < 0) {
              reject(new Error('请选择支付方式'));
            } else {
              resolve(tapIndex);
            }
          },
          fail: (res) => {
            reject(res);
          },
        });
      });
    },

    /// 支付宝支付
    _alipay(params) {
      return new Promise((resolve, reject) => {
        uni
          .requestPayment({ ...params, provider: 'alipay' })
          .then((payRes) => {
            const alipayPayRes = (payRes || []).filter(
              (item) => (item || {}).resultCode,
            );
            const { resultCode } = (alipayPayRes || [])[0] || {};
            if (
              resultCode === '9000' ||
              resultCode === '8000' ||
              resultCode === '6004'
            ) {
              resolve(payRes);
            } else {
              const message =
                {
                  4000: '订单处理失败',
                  6001: '您取消了支付',
                  6002: '网络连接出错',
                }[resultCode] ?? '';
              reject(message ? new Error(message) : payRes);
            }
          })
          .catch((error) => {
            reject(error);
          });
      });
    },

    /// 支付宝医保支付授权
    _alipayNhsampAuth({ prePayApiName, prePayParams = {}, mfrstre = false }) {
      return new Promise(async (resolve, reject) => {
        //#ifdef MP-ALIPAY
        try {
          // 医保授权
          const scopes = ['nhsamp', 'auth_user'];
          await alipayAuth(this, scopes);

          // 获取经纬度信息
          const locationInfo = await this._alipayLocation();

          // 电子医保授权
          prePayParams = {
            ...prePayParams,
            uldLatlnt: `${locationInfo.longitude},${locationInfo.latitude}`,
          };
          let page = `pages/hospital/nhsamp/nhsampLoad?api=${prePayApiName}&params=${JSON.stringify(
            prePayParams,
          )}&mfrstre=${mfrstre}`; // 医保订单回调页面
          const callUrl = `alipays://platformapi/startapp?appId=${
            this.appId
          }&page=${encodeURIComponent(page)}`;
          console.log('页面回调地址：', callUrl);
          const res = await this.$u.api.alipayMedicalAuth({ callUrl });

          if (!(res || {}).succeed) return reject(res);

          const {
            authUrl = '',
            jump = '1', // 0-用户已授权医保支付，不需跳转  1-用户未授权医保支付，需要跳转
            authId,
            medialAuthId,
          } = (res || {}).data || {};

          if (jump === '0') {
            // 用户已授权医保支付
            console.log('用户已授权医保支付');
            page = `/${page}&resultCode=SUCCESS&medialAuthId=${medialAuthId}&authId=${authId}&jump=${jump}`;
            uni.navigateTo({ url: page }); // 跳转订单页面
          } else if (jump === '1') {
            // 用户未授权医保支付
            console.log('用户未授权医保支付');
            if (!authUrl.length) return reject(res);
            console.log('医保授权地址：', authUrl);

            // 记录当前页面地址，若用户在支付宝取消授权则返回该页面
            var pages = getCurrentPages(); // 获取栈实例
            let currentPage =
              pages && pages.length
                ? pages[pages.length - 1]['$page']['fullPath']
                : '';
            console.log('当前页面地址：', currentPage);
            this.$u.vuex('vuex_order_path', currentPage);

            // 跳转到电子医保授权页面
            my.ap.navigateToAlipayPage({
              path: encodeURIComponent(authUrl),
              success: (res) => {
                // 等待授权后进入回调页面支付
                console.log('授权页面跳转成功', res);
              },
              fail: (err) => {
                console.log('授权页面跳转失败', err);
                return reject(err);
              },
            });
          }
        } catch (error) {
          console.log('获取授权失败', JSON.stringify(error));
          reject(error);
        }
        //#endif

        //#ifndef MP-ALIPAY
        reject(new Error('获取授权失败'));
        //#endif
      });
    },

    /// 支付宝获取经纬度
    _alipayLocation() {
      return new Promise((resolve, reject) => {
        //#ifdef MP-ALIPAY
        my.getLocation({
          success: (res) => {
            console.log('获取经纬度成功：', res);
            resolve(res);
          },
          fail: (err) => {
            console.log('获取经纬度失败：', err);
            const { error, errorMessage } = err;
            switch (error) {
              case 11: // 用户设备未开启定位功能，或未授予支付宝定位权限
                my.showAuthGuide({ authType: 'LBS' });
                break;
              case 2002: // 用户之前已经拒绝授权且勾选了“总是保持以上选择，不再询问”
              case 2003: // 用户在对小程序授权地理位置的提示弹框里点击了拒绝，且同时勾选了 “总是保持以上选择，不再询问”
                uni.showModal({
                  title: '提示',
                  content: '请授权获取地理位置信息',
                  confirmText: '立即授权',
                  success: (res) => {
                    if (res.confirm) {
                      my.openSetting();
                    }
                  },
                });
                break;
              default:
                my.alert({
                  title: '定位失败',
                  content: errorMessage || '获取位置信息异常',
                });
                break;
            }
            reject(new Error('获取位置信息异常'));
          },
        });
        //#endif

        //#ifndef MP-ALIPAY
        reject(new Error('获取位置信息异常'));
        //#endif
      });
    },

    /**
     * 支付宝医保支付
     */
    alipayNhsampPayment({ params = {} }) {
      return new Promise((resolve, reject) => {
        //#ifdef MP-ALIPAY
        my.tradePay({
          orderStr: params.orderStr,
          success: (payRes) => {
            const { resultCode } = payRes || {};
            if (
              resultCode === '9000' ||
              resultCode === '8000' ||
              resultCode === '6004'
            ) {
              resolve(payRes);
            } else {
              const message =
                {
                  4000: '订单处理失败',
                  6001: '您取消了支付',
                  6002: '网络连接出错',
                }[resultCode] ?? '';
              reject(message ? new Error(message) : payRes);
            }
          },
          fail: (error) => {
            reject(error);
          },
        });
        //#endif

        //#ifndef MP-ALIPAY
        reject('仅支持支付宝医保支付');
        //#endif
      });
    },
  },
};
