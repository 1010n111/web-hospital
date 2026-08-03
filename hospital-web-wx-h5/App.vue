<script>
import Vue from 'vue';
import monitor from './utils/alipayLogger';

import pages from 'uni-pages?{"type":"style"}';
import setting from '@/common/setting.js'
export default {
  // 此处globalData为了演示其作用，不是uView框架的一部分
  globalData: {
    username: '',
    mfrstre: true, // 是否启用支付宝蚂蚁森林能量收集功能，仅支付宝有效
    aliNhsamp: true, // 是否开启支付宝医保支付，仅支付宝有效
  },
  onLaunch(options) {
    // 1.1.0版本之前关于http拦截器代码，已平滑移动到/common/http.interceptor.js中
    // 注意，需要在/main.js中实例化Vue之后引入如下(详见文档说明)：
    // import httpInterceptor from '@/common/http.interceptor.js'
    // Vue.use(httpInterceptor, app)
    // process.env.VUE_APP_PLATFORM 为通过js判断平台名称的方法，结果分别如下：
    /**
     * h5，app-plus(nvue下也为app-plus)，mp-weixin，mp-alipay......
     */
    monitor.init({
      pid: '6egnsjrgd4qlreem8bmlrq==',
      options: options,
      sample: 1,
      autoReportApi: true,
      autoReportPage: true,
      // Http请求返回数据中状态码字段名称
      code: ['code'],
      // Http返回数据中的error message字段名称
      msg: ['msg'],
      miniVersion: '0.0.22',
    });

    // 在导航栏标题中显示版本号
    let setNavigationBarTitle = uni.setNavigationBarTitle;
    uni.setNavigationBarTitle = (options) => {
      setNavigationBarTitle({
        ...options,
        title: `(V0.0.21)${options.title || ''}`,
      });
    };
    const navigates = ['navigateTo', 'reLaunch', 'redirectTo', 'switchTab'];
    navigates.map((type) => {
      uni.addInterceptor(type, {
        complete(res) {
          setTimeout(() => {
            const allPages = (pages || {}).pages || {};
            const curPages = getCurrentPages() || [];
            if (Object.keys(allPages).length && curPages.length) {
              const route = (curPages[curPages.length - 1] || {}).route || '';
              const curTitle = (allPages[route] || {}).defaultTitle || '';
              if (curTitle.length) {
                uni.setNavigationBarTitle({ title: curTitle });
              }
            }
          }, 500);
        },
      });
    });
  },
  methods: {
    // 姓名脱敏
    handleName(name) {
      let arr = Array.from(name);
      let result = '';
      if (arr.length === 2) {
        result = '*' + arr[1];
      } else if (arr.length > 2) {
        for (let i = 0; i < arr.length - 1; i++) {
          arr[i] = '*';
        }
        result = arr.join('');
      } else {
        return name;
      }
      return result;
    },
    // 手机号脱敏
    handleMobile(mobile) {
      if (mobile && mobile.length) {
        return mobile.replace(/^(.{3})(?:\d+)(.{2})$/, '$1****$2');
      } else {
        return mobile;
      }
    },
    // 证件号脱敏
    handleCardNo(cardNo) {
      if (cardNo && cardNo.length) {
        return cardNo.replace(/^(.{1})(?:\d+)(.{1})$/, '$1**********$2');
      } else {
        return cardNo;
      }
    },
    // 服务端登录
    doSignInReq(username, password, retry) {
      this.$u.api
        .signIn({ username, password })
        .then((res) => {
          if (res && res.succeed && res.data) {
            let { openid, sessionKey, token, typeId, userId, name } = res.data;
            this.$u.vuex('vuex_token', token);
            this.$u.vuex('vuex_user.openid', openid);
            this.$u.vuex('vuex_user.userId', userId);
            this.$u.vuex('vuex_user.typeId', typeId);
            this.$u.vuex('vuex_user.name', name);

            // this.checkPatient();
          } else {
            let { codeMsg } = res || {};
            uni.showModal({
              title: '提示',
              content: codeMsg || '登录授权失败，请重试！',
              showCancel: false,
              confirmText: '立即重试',
              success: () => {
                if (retry) {
                  retry();
                }
              },
            });
          }
        })
        .catch((err) => {
          // uni.showModal({
          //   title: '提示',
          //   content: '登录失败，网络链接有误，请重试！',
          //   showCancel: false,
          //   confirmText: '立即重试',
          //   success: () => {
          //     if (retry) {
          //       retry();
          //     }
          //   },
          // });
        });
    },
    // 客户端授权
    signIn(typeId, scopes) {
      uni.login({
        scopes,
        success: (loginRes) => {
          let { code } = loginRes || {};
          if (code) {
            let usernameObj = { code, typeId };
            this.doSignInReq(JSON.stringify(usernameObj), typeId, () =>
              this.signIn(typeId, scopes),
            );
          } else {
            uni.navigateBack({
              delta: 1,
            });
            // uni.showModal({
            //   title: '提示',
            //   content: '登录授权失败，请重试！',
            //   showCancel: false,
            //   confirmText: '立即重试',
            //   success: () => {
            //     this.signIn(typeId, scopes);
            //   },
            // });
          }
        },
        fail: (err) => {
          uni.navigateBack({
            delta: 1,
          });
          console.log(err);
          // uni.showModal({
          //   title: '提示',
          //   content: '登录授权失败，请重试！',
          //   showCancel: false,
          //   confirmText: '立即重试',
          //   success: () => {
          //     this.signIn(typeId, scopes);
          //   },
          // });
        },
        complete(e) {
          console.log(JSON.stringify(e));
        },
      });
    },
    // 无就诊人提醒
    warnPatient(patient) {
      if (!patient || !patient.id) {
        uni.showModal({
          title: '提示',
          content: '暂无就诊人',
          confirmText: '添加就诊人',
          success: (res) => {
            if (res.confirm) {
              uni.navigateTo({
                url: '/pages/hospital/patientCreate/patientCreate',
              });
            } else if (res.cancel) {
              uni.navigateBack({ delta: 1 });
            }
          },
        });
      }
    },
    // 检查就诊人
    async checkPatient() {
      //#ifdef MP-ALIPAY
      let accountInfo; // 当前账户信息
      let patientList = []; // 就诊人列表

      try {
        // 获取账户信息
        const accountInfoRes = await this.$u.api.alipayAccountInfo();
        if (accountInfoRes && accountInfoRes.succeed) {
          accountInfo = accountInfoRes.data || {};
        }
        if (!accountInfo) throw new Error('accountInfo is empty!');

        // 缓存当前账户信息
        this.$u.vuex('vuex_user_aliapp.avatar', accountInfo.avatar);
        this.$u.vuex('vuex_user_aliapp.certNo', accountInfo.certNo);
        this.$u.vuex('vuex_user_aliapp.mobile', accountInfo.mobile);
        this.$u.vuex('vuex_user_aliapp.userId', accountInfo.userId);
        this.$u.vuex('vuex_user_aliapp.userName', accountInfo.userName);

        // 获取就诊人信息
        const patientRes = await this.$u.api.patientList({ pageIndex: 1 });
        if (patientRes && patientRes.succeed) {
          patientList = (patientRes.data || {}).rows || [];
        }

        // 检查就诊人，若无当前账户对应就诊人，则跳转到创建就诊人
        if (
          !patientList ||
          !patientList.length ||
          patientList.findIndex((i) => i.mobile === accountInfo.mobile) < 0
        ) {
          uni.navigateTo({
            url:
              '/pages/hospital/patientCreate/patientCreate?account=' +
              encodeURIComponent(JSON.stringify(accountInfo)),
          });
        } else {
          const pages = getCurrentPages();
          // 声明一个pages使用getCurrentPages方法
          const curPage = pages[pages.length - 1];
          // 声明一个当前页面
          if (curPage.onLoad) {
            curPage.onLoad(curPage.options); // 传入参数
          }
          if (curPage.onShow) {
            curPage.onShow();
          }
          if (curPage.onReady) {
            curPage.onReady();
          }
        }
      } catch (err) {
        console.log('就诊人检查失败', err);
      }
      //#endif
    },
  },
  onShow(options) {
    let scopes = [];

    //#ifdef MP-ALIPAY
    scopes.push('auth_base'); // 静默授权
    // scopes.push('nhsamp'); // 医保信息
    // scopes.push('auth_user'); // 用户信息
    // scopes.push('hospital_order'); // 通知
    //#endif

    //#ifdef MP-WEIXIN
    this.signIn('weapp', scopes);
    //#endif

    Vue.prototype.$handleName = this.handleName;
    Vue.prototype.$handleMobile = this.handleMobile;
    Vue.prototype.$handleCardNo = this.handleCardNo;
    Vue.prototype.$warnPatient = this.warnPatient;

    //#ifdef MP-ALIPAY
    const { path } = options || {};
    if (path && path.includes('nhsampLoad')) {
      console.log('支付宝医保授权回调，无需重新登录');
      return;
    }
    this.signIn('aliapp', scopes);
    //#endif

    //#ifdef H5
    let token = '';
    if (this.$store && this.$store.state) {
      token = this.$store.state.vuex_token;
    }
		
		//测试代码
		// const { tokenZYY, tokenFYBJ, tokenXHZYY } = setting
		// token = tokenXHZYY
  //   this.$u.vuex('vuex_token', token)
		
    if (token) {
      // 已经登录
    } else {
      let { openId } = options.query || {};
      if (openId) {
        // 登录授权成功回调
        let typeId = 'h5app';
        let usernameObj = { code: openId, typeId };

        this.doSignInReq(JSON.stringify(usernameObj), typeId, () =>
          location.reload(),
        );
      } else {
        this.$u.api
          .h5MPSign({})
          .then((res) => {
            if (res && res.succeed) {
              location.href = res.data;
            } else {
              uni.showModal({
                title: '提示',
                content: '获取登录凭证失败，请刷新！',
                showCancel: false,
                success() {
                  location.reload();
                },
              });
            }
          })
          .catch((e) => {
            uni.showModal({
              title: '提示',
              content: '获取登录凭证失败，请刷新！',
              showCancel: false,
              success() {
                location.reload();
              },
            });
          });
      }
    }
    //#endif
  },
};
</script>

<style lang="scss">
@import 'uview-ui/index.scss';
@import 'common/demo.scss';
</style>
