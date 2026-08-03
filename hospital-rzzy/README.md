#### 互联网医院客户端

### 打包前配置

首页上部菜单显示由 `common/setting.js` 中的 `homeTopMenus` 控制。打包前按医院需要将对应菜单 key 设置为 `true` 或 `false`，例如隐藏影像检查可设置：

```js
homeTopMenus: {
	// ...
	dicomReport: false,
}
```

`问卷调查`、`体检报告`、`住院清单` 仍会同时受 `hospitalFlag` 控制；`homeTopMenus` 只负责在对应医院逻辑允许的基础上继续显示或隐藏单个菜单项。
