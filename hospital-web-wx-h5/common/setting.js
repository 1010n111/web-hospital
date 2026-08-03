const projectSetting = {
	// 测试用token - 请在部署前配置
	tokenZYY: '',
	tokenFYBJ: '',
	tokenXHZYY: '',
	// 医院标识类型，（汝州妇幼保健院：1，其他： 0）
	hospitalFlag: 0,
	// 首页上部菜单显示控制，打包前按医院需要调整
	homeTopMenus: {
		register: true,
		outpatientPay: true,
		checkReport: true,
		inpatientDeposit: true,
		registerRecord: true,
		questionPaper: true,
		healthReport: true,
		inpatientList: true,
		dicomReport: true,
	},
	// api服务请求地址
	// 部署前按医院需要调整
	requestApiUrl: 'https://your-domain.com'
}
export default projectSetting
