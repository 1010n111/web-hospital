// 如果没有通过拦截器配置域名的话，可以在这里写上完整的URL(加上域名部分)
let hotSearchUrl = "/ebapi/store_api/hot_search";
let indexUrl = "/ebapi/public_api/index";

let signInUrl = "/api/user/sign_in"; // 登录
let departmentListUrl = "/api/department/list"; // 部门列表
let doctorListUrl = "/api/doctor/list"; // 医生列表
let doctorDetailMoreUrl = "/api/doctor/detail_more"; // 医生详情更多
let doctorDetailUrl = "/api/doctor/detail";
let registerRecordPreUrl = "/api/register_record/pre";
let patientListAllUrl = "/api/patient/list_all";
let patientCreateUrl = "/api/patient/create";
let registerRecordCreateUrl = "/api/register_record/create";
let payRecordPaymentCancelUrl = "/api/pay_record/payment_cancel";
let payRecordPaymentWxCheckUrl = "/api/pay_record/payment_wx_check";
let payRecordPaymentAliCheckUrl = "/api/pay_record/payment_ali_check";
let patientListUrl = "/api/patient/list";
let registerRecordListUrl = "/api/register_record/list";
let registerRecordRefundUrl = "/api/register_record/refund";
let registerRecordRepayUrl = "/api/register_record/repay";
let registerRecordDetailUrl = "/api/register_record/detail";
let homeDataUrl = "/api/home/data";
let departmentDetailUrl = "/api/department/detail";
let doctorListFollowUrl = "/api/doctor/list_follow";
let outpatientRecordListUrl = "/api/outpatient_record/list";
let outpatientRecordPaymentListUrl = "/api/outpatient_record/payment_list";
let outpatientRecordPaymentUrl = "/api/outpatient_record/payment";
let checkResultListUrl = "/api/check_result/list";
let checkResultDetailUrl = "/api/check_result/detail";
let analyzeResultUrl = "/api/deepseek/analyzeResult";
let inpatientRecordListUrl = "/api/inpatient_record/list";
let messageListUrl = "/api/message/list";
let messageDetailUrl = "/api/message/detail";
let h5MPSignURL = "/api/home/h5_mp_sign_url";
let inpatientRecordPaymentUrl = "/api/inpatient_record/payment";
let h5MPSignatureUrl = "/api/home/h5_mp_signature";
let hospitalDetailUrl = "/api/home/hospital_detail";
let patientDetailUrl = "/api/patient/detail";
let patientUpdateUrl = "/api/patient/update";
let userDetailUrl = "/api/user/detail";
let doctorFollowUrl = "/api/doctor/follow";
let doctorFollowCancelUrl = "/api/doctor/follow_cancel";
let testResultListUrl = "/api/test_result/list";
let testResultDetailUrl = "/api/test_result/detail";
let informationListUrl = "/api/information/list";
let informationDetailUrl = "/api/information/detail";
let outpatientRecordDetailUrl = "/api/outpatient_record/detail";
let patientDeleteUrl = "/api/patient/delete";
let inpatientRecordDetailUrl = "/api/inpatient_record/detail";
let questionnaireListUrl = "/api/questionnaire/list";
let questionnaireDetailUrl = "/api/questionnaire/detail";
let questionnaireAnswerUrl = "/api/questionnaire/answer";
let healthReportUrl = "/api/health/getCheckReportList";

let archiveCheckUrl = "/api/patient/check/archive";
let covid19CategoriesUrl = "/api/covid19/test_type";
let registCovid19OrderUrl = "/api/covid19_test/order/registCovid19Order";
let covid19OrderPayUrl = "/api/covid19_test/payment";
let covid19OrderPayResultUrl = "/api/covid19_test/order/detail";
let covid19OrderListUrl = "/api/covid19_test/order/list";
let covid19ResultListUrl = "/api/covid19_test/result/list";
let covid19ReportDetailUrl = "/api/covid19_test/order/xxx";

let clouldCheckReportListUrl = "/api/health/getClouldCheckReportList";
let clouldCheckReportDetailUrl = "/api/health/redirectViewNa";

let inpatientListUrl = "/api/inpatient_record/feeRecord";

let alipayAccountInfoUrl = "/api/alipay/userInfoShare";
let alipayMedicalAuthUrl = "/api/alipay/medicalAuth";
let alipayEnergyCollectUrl = "/api/alipay/energyCollect";

let registerPayOrderDetailUrl = "/api/register_record/getPayOrderDetail";
let outpatientPayOrderDetailUrl = "/api/outpatient_record/getPayOrderDetail";
let orderNavInfoUrl = "/api/register_record/getNaviInfo";
let departmentImageListUrl = "/api/department/getImageList";

let getcheckinterrogationUrl = "/api/check_result/interrogation";
let getcheckaiInterrogationUrl = "/api/check_result/aiInterrogation";
let getcheckdeepSeekAnalyzeUrl = "/api/check_result/deepSeekAnalyze";
let deepseekinitstreamUrl = "/api/deepseek/init-stream";

// 此处第二个参数vm，就是我们在页面使用的this，你可以通过vm获取vuex等操作，更多内容详见uView对拦截器的介绍部分：
// https://uviewui.com/js/http.html#%E4%BD%95%E8%B0%93%E8%AF%B7%E6%B1%82%E6%8B%A6%E6%88%AA%EF%BC%9F
const install = (Vue, vm) => {
  // 此处没有使用传入的params参数
  let getSearch = (params = {}) =>
    vm.$u.get(hotSearchUrl, {
      id: 2,
    });

  // 此处使用了传入的params参数，一切自定义即可
  let getInfo = (params = {}) => vm.$u.post(indexUrl, params);

  let signIn = (params = {}) =>
    vm.$u.post(signInUrl, params, {
      "content-type": "application/x-www-form-urlencoded",
    });
  let departmentList = (params = {}) => vm.$u.get(departmentListUrl, params);
  let doctorList = (params = {}) => vm.$u.get(doctorListUrl, params);
  let doctorDetailMore = (params = {}) =>
    vm.$u.get(doctorDetailMoreUrl, params);
  let registerRecordPre = (params = {}) =>
    vm.$u.get(registerRecordPreUrl, params);
  let patientListAll = (params = {}) => vm.$u.get(patientListAllUrl, params);

  let patientCreate = (params = {}) => vm.$u.post(patientCreateUrl, params);
  let patientUpdate = (params = {}) => vm.$u.post(patientUpdateUrl, params);
  let registerRecordCreate = (params = {}) =>
    vm.$u.post(registerRecordCreateUrl, params);
  let payRecordPaymentCancel = (params = {}) =>
    vm.$u.get(payRecordPaymentCancelUrl, params);
  let payRecordPaymentWxCheck = (params = {}) =>
    vm.$u.get(payRecordPaymentWxCheckUrl, params);
  let payRecordPaymentAliCheck = (params = {}) =>
    vm.$u.get(payRecordPaymentAliCheckUrl, params);
  let patientList = (params = {}) => vm.$u.get(patientListUrl, params);
  let registerRecordList = (params = {}) =>
    vm.$u.get(registerRecordListUrl, params);
  let registerRecordRefund = (params = {}) =>
    vm.$u.get(registerRecordRefundUrl, params);
  let registerRecordRepay = (params = {}) =>
    vm.$u.get(registerRecordRepayUrl, params);
  let registerRecordDetail = (params = {}) =>
    vm.$u.get(registerRecordDetailUrl, params);

  let homeData = (params = {}) => vm.$u.get(homeDataUrl, params);
  let departmentDetail = (params = {}) =>
    vm.$u.get(departmentDetailUrl, params);
  let doctorListFollow = (params = {}) =>
    vm.$u.get(doctorListFollowUrl, params);
  let outpatientRecordList = (params = {}) =>
    vm.$u.get(outpatientRecordListUrl, params);
  let outpatientRecordPaymentList = (params = {}) =>
    vm.$u.get(outpatientRecordPaymentListUrl, params);
  let outpatientRecordPayment = (params = {}) =>
    vm.$u.get(outpatientRecordPaymentUrl, params);
  let checkResultList = (params = {}) => vm.$u.get(checkResultListUrl, params);
  let checkResultDetail = (params = {}) =>
    vm.$u.get(checkResultDetailUrl, params);
  let analyzeResult = (params = {}) => vm.$u.post(analyzeResultUrl, params);
  let inpatientRecordList = (params = {}) =>
    vm.$u.get(inpatientRecordListUrl, params);
  let doctorDetail = (params = {}) => vm.$u.get(doctorDetailUrl, params);
  let messageList = (params = {}) => vm.$u.get(messageListUrl, params);
  let messageDetail = (params = {}) => vm.$u.get(messageDetailUrl, params);
  let h5MPSign = (params = {}) =>
    vm.$u.post(h5MPSignURL, params, {
      "content-type": "application/x-www-form-urlencoded",
    });
  let inpatientRecordPayment = (params = {}) =>
    vm.$u.post(inpatientRecordPaymentUrl, params);

  let h5MPSignature = (params = {}) => vm.$u.get(h5MPSignatureUrl, params);
  let hospitalDetail = (params = {}) => vm.$u.get(hospitalDetailUrl, params);
  let patientDetail = (params = {}) => vm.$u.get(patientDetailUrl, params);
  let userDetail = (params = {}) => vm.$u.get(userDetailUrl, params);
  let doctorFollow = (params = {}) => vm.$u.get(doctorFollowUrl, params);
  let doctorFollowCancel = (params = {}) =>
    vm.$u.get(doctorFollowCancelUrl, params);

  let testResultList = (params = {}) => vm.$u.get(testResultListUrl, params);
  let testResultDetail = (params = {}) =>
    vm.$u.get(testResultDetailUrl, params);
  let informationList = (params = {}) => vm.$u.get(informationListUrl, params);
  let informationDetail = (params = {}) =>
    vm.$u.get(informationDetailUrl, params);
  let outpatientRecordDetail = (params = {}) =>
    vm.$u.get(outpatientRecordDetailUrl, params);
  let patientDelete = (params = {}) => vm.$u.get(patientDeleteUrl, params);
  let inpatientRecordDetail = (params = {}) =>
    vm.$u.get(inpatientRecordDetailUrl, params);

  let questionnaireList = (params = {}) =>
    vm.$u.get(questionnaireListUrl, params);
  let questionnaireDetail = (params = {}) =>
    vm.$u.get(questionnaireDetailUrl, params);
  let questionnaireAnswer = (params = {}) =>
    vm.$u.post(questionnaireAnswerUrl, params);
  let healthReportList = (params = {}) => vm.$u.get(healthReportUrl, params);

  let archiveCheck = (params = {}) => vm.$u.get(archiveCheckUrl, params);
  let covid19Categories = (params = {}) =>
    vm.$u.post(covid19CategoriesUrl, params);
  let registCovid19Order = (params = {}) =>
    vm.$u.get(registCovid19OrderUrl, params);
  let covid19OrderPay = (params = {}) => vm.$u.post(covid19OrderPayUrl, params);
  let covid19OrderPayResult = (params = {}) =>
    vm.$u.get(covid19OrderPayResultUrl, params);
  let covid19OrderList = (params = {}) =>
    vm.$u.get(covid19OrderListUrl, params);
  let covid19ResultList = (params = {}) =>
    vm.$u.get(covid19ResultListUrl, params);
  let covid19ReportDetail = (params = {}) =>
    vm.$u.get(covid19ReportDetailUrl, params);

  let clouldCheckReportList = (params = {}) =>
    vm.$u.get(clouldCheckReportListUrl, params);
  let clouldCheckReportDetail = (params = {}) =>
    vm.$u.get(clouldCheckReportDetailUrl, params);

  let inpatientList = (params = {}) => vm.$u.get(inpatientListUrl, params);

  let alipayAccountInfo = (params = {}) =>
    vm.$u.get(alipayAccountInfoUrl, params);
  let alipayMedicalAuth = (params = {}) =>
    vm.$u.get(alipayMedicalAuthUrl, params);
  let alipayEnergyCollect = (params = {}) =>
    vm.$u.get(alipayEnergyCollectUrl, params);

  let registerPayOrderDetail = (params = {}) =>
    vm.$u.get(registerPayOrderDetailUrl, params);
  let outpatientPayOrderDetail = (params = {}) =>
    vm.$u.get(outpatientPayOrderDetailUrl, params);
  let orderNavInfo = (params = {}) => vm.$u.get(orderNavInfoUrl, params);
  // 通过患者身份证号，获取电子胶片信息
  let departmentImageList = (params = {}) =>
    vm.$u.post(departmentImageListUrl, params);
  let getcheckinterrogation = (params = {}) =>
    vm.$u.get(getcheckinterrogationUrl, params);
  let getcheckaiInterrogation = (params = {}) =>
    vm.$u.get(getcheckaiInterrogationUrl, params);
  let getcheckdeepSeekAnalyze = (params = {}) =>
    vm.$u.get(getcheckdeepSeekAnalyzeUrl, params);
  let deepseekinitstream = (params = {}) =>
    vm.$u.post(deepseekinitstreamUrl, params);
  // 将各个定义的接口名称，统一放进对象挂载到vm.$u.api(因为vm就是this，也即this.$u.api)下
  vm.$u.api = {
    getSearch,
    getInfo,
    doctorFollow,
    testResultDetail,
    doctorFollowCancel,
    informationList,
    informationDetail,
    signIn,
    testResultList,
    departmentList,
    doctorList,
    doctorDetailMore,
    doctorDetail,
    registerRecordPre,
    patientListAll,
    patientList,
    patientCreate,
    registerRecordCreate,
    payRecordPaymentCancel,
    registerRecordList,
    registerRecordRefund,
    registerRecordRepay,
    registerRecordDetail,
    homeData,
    departmentDetail,
    doctorListFollow,
    outpatientRecordList,
    outpatientRecordPayment,
    checkResultList,
    analyzeResult,
    patientDelete,
    checkResultDetail,
    inpatientRecordList,
    messageList,
    messageDetail,
    h5MPSign,
    inpatientRecordPayment,
    h5MPSignature,
    hospitalDetail,
    patientDetail,
    patientUpdate,
    userDetail,
    outpatientRecordDetail,
    outpatientRecordPaymentList,
    payRecordPaymentWxCheck,
    payRecordPaymentAliCheck,
    inpatientRecordDetail,
    questionnaireList,
    questionnaireDetail,
    questionnaireAnswer,
    healthReportList,
    archiveCheck,
    covid19Categories,
    covid19OrderPay,
    covid19OrderPayResult,
    covid19OrderList,
    covid19ResultList,
    covid19ReportDetail,
    registCovid19Order,
    clouldCheckReportList,
    clouldCheckReportDetail,
    inpatientList,
    alipayAccountInfo,
    alipayMedicalAuth,
    alipayEnergyCollect,
    registerPayOrderDetail,
    outpatientPayOrderDetail,
    orderNavInfo,
    departmentImageList,
    getcheckinterrogation,
    getcheckaiInterrogation,
    getcheckdeepSeekAnalyze,
    deepseekinitstream,
  };
};

export default {
  install,
};
