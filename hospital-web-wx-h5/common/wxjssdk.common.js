import wx from 'jweixin-module'

function GetSignature (vm, callback) {
  vm.$u.api.h5MPSignature({
    url: window.location.href.split('#')[0]
  }).then((res) => {
	if (res && res.succeed) {
		let {
		  appId, timestamp, signature, nonceStr
		} = res.data
		wx.config({
		  beta: true,
		  debug: false,
		  appId,
		  timestamp,
		  nonceStr,
		  signature,
		  // 这里是把所有的方法都写出来了 如果只需要一个方法可以只写一个
		  jsApiList: [
		    'checkJsApi',
		    'onMenuShareTimeline',
		    'onMenuShareAppMessage',
		    'hideMenuItems',
		    'showMenuItems',
		    'hideAllNonBaseMenuItem',
		    'showAllNonBaseMenuItem',
		    'chooseImage',
		    'previewImage',
		    'uploadImage',
		    'downloadImage',
		    'openLocation',
		    'getLocation',
		    'hideOptionMenu',
		    'showOptionMenu',
		    'chooseWXPay'
		  ]
		})
		wx.ready(function () {
		  console.log(callback, 'callback')
		  if (callback) callback()
		})
	} else {
		let { codeMsg } = res || {}
		console.log('获取签名内容失败, codeMsg:' + codeMsg)
		uni.showModal({
			title: '提示',
			content: '获取签名内容失败，请重试！',
			showCancel: false,
			success() {}
		})
	}
  }).catch(e => {
	  console.log(e)
	  uni.showModal({
	  	title: '提示',
	  	content: '获取签名内容失败，请重试！网络异常！',
	  	showCancel: false,
	  	success() {}
	  })
  })
}
export {
  GetSignature
}