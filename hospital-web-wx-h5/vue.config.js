module.exports = {
  // 配置路径别名
  configureWebpack: {
    devServer: {
      // 调试时允许内网穿透，让外网的人访问到本地调试的H5页面
      disableHostCheck: true,
      proxy: {
        '/api': {
          target: 'http://localhost:9091',
          changeOrigin: true, //是否跨域
          secure: false, // 设置支持https协议的代理
        },
		"/image":{
			target: 'http://localhost:9091/image',
			changeOrigin: true, //是否跨域
			secure: false, // 设置支持https协议的代理
		}
      },
    },
  },
  //productionSourceMap: false,
};
