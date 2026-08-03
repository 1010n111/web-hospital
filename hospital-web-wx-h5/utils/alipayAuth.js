/**
 * @ Author: StephenChen
 * @ Create Time: 2022-12-19 14:52:50
 * @ Modified by: StephenChen
 * @ Modified time: 2022-12-19 14:58:37
 * @ Description: 支付宝授权
 */

// scopes.push('auth_base'); // 静默授权
// scopes.push('nhsamp'); // 医保信息
// scopes.push('auth_user'); // 用户信息
// scopes.push('mfrstre'); // 蚂蚁森林能量
// scopes.push('hospital_order'); // 消息通知

function alipayAuth(vm, scopes = []) {
  return new Promise(async (resolve, reject) => {
    //#ifdef MP-ALIPAY
    try {
      console.log(`---------- 开始支付宝授权: ${scopes} ----------`);
      const singinRes = await signIn('aliapp', scopes);
      console.log('支付宝授权成功:', JSON.stringify(singinRes));

      console.log('开始服务端登录');
      await doSignInReq(vm, JSON.stringify(singinRes), 'aliapp');
      console.log('服务端登录成功');

      // 用户信息
      let accountInfo;
      if (scopes.includes('auth_user')) {
        console.log('开始更新账户实名信息');
        accountInfo = await updateAccountInfo(vm);
        console.log('更新账户实名信息成功');
      }

      console.log('---------- 支付宝授权完成 ----------');
      resolve(accountInfo);
    } catch (error) {
      console.log('支付宝授权失败:', error);
      console.log('---------- 支付宝授权完成 ----------');
      reject(error);
    }
    //#endif

    //#ifndef MP-ALIPAY
    resolve();
    //#endif
  });
}

// 客户端授权
function signIn(typeId, scopes) {
  console.log('支付宝授权：', JSON.stringify(scopes));
  return new Promise((resolve, reject) => {
    uni.login({
      scopes,
      success: (loginRes) => {
        let { code } = loginRes || {};
        code ? resolve({ code, typeId }) : reject();
      },
      fail: reject,
    });
  });
}

// 服务端登录
function doSignInReq(vm, username, password) {
  console.log('服务端登录：', JSON.stringify({ username, password }));
  return new Promise((resolve, reject) => {
    vm.$u.api
      .signIn({ username, password })
      .then((res) => {
        if (res && res.succeed && res.data) {
          let { token } = res.data || {};
          vm.$u.vuex('vuex_token', token);
          resolve();
        } else {
          reject();
        }
      })
      .catch(() => reject());
  });
}

// 更新账户实名信息
function updateAccountInfo(vm) {
  return new Promise(async (resolve, reject) => {
    try {
      uni.showLoading({ title: '请稍后...' });

      // 获取实名信息
      const accountInfoRes = await vm.$u.api.alipayAccountInfo();
      if (!(accountInfoRes || {}).succeed || !(accountInfoRes || {}).data) {
        throw new Error();
      }
      // 缓存实名信息
      const accountInfo = accountInfoRes.data || {};
      vm.$u.vuex('vuex_user_aliapp.avatar', accountInfo.avatar);
      vm.$u.vuex('vuex_user_aliapp.certNo', accountInfo.certNo);
      vm.$u.vuex('vuex_user_aliapp.mobile', accountInfo.mobile);
      vm.$u.vuex('vuex_user_aliapp.userId', accountInfo.userId);
      vm.$u.vuex('vuex_user_aliapp.userName', accountInfo.userName);

      uni.hideLoading();

      resolve(accountInfo);
    } catch (error) {
      uni.hideLoading();
      reject(error);
    }
  });
}

export { alipayAuth };
