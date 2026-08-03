module.exports = {
  // 配置路径别名
  configureWebpack: {
    devServer: {
      // 调试时允许内网穿透，让外网的人访问到本地调试的H5页面
      disableHostCheck: true,
      proxy: {
        '/api': {
          //"target": "http://wx.rzsfybjy.com", //目标接口域名
          // "target": "http://localhost:9090", //目标接口域名AppID
          // "target": "http://app.hospital.yirgacheffe.cn",
          // "target": "http://wx.lnbxly.com/service",
          // target: 'https://xfgzh.zhihis.net',
          target: 'http://127.0.0.1:9091',
          changeOrigin: true, //是否跨域
          secure: false, // 设置支持https协议的代理
        },
		"/image":{
			target: 'http://xfgzh.zhihis.net/image',
			// target: 'http://127.0.0.1:9091/image',
			changeOrigin: true, //是否跨域
			secure: false, // 设置支持https协议的代理
		}
      },
    },
  },
  //productionSourceMap: false,
};
