# hospital-app 支付逻辑审查报告

审查时间：2026-05-27  
范围：`hospital-app` 支付创建、支付回调、主动查询、取消支付、退款、退款回调、超时关闭、HIS 同步相关逻辑。  
方式：静态源码审查，未修改代码，未运行测试。

## 总体结论

当前 `hospital-app` 支付逻辑存在多处生产级高风险，主要集中在：

- 支付回调可信边界不足，尤其支付宝异步回调未见验签。
- 回调成功处理未校验本地订单号、金额、商户/应用身份。
- 支付取消接口被安全配置放行，且缺少用户归属校验。
- 退款流程存在竞态、重复退款和退款记录匹配不严的问题。
- 支付成功状态、本地业务状态、HIS 同步放在同一流程中，容易出现资金与业务状态不一致。
- 挂号号源锁定/释放逻辑存在明显方向错误风险。

建议优先修复回调验签与订单金额校验、取消接口权限、退款记录先落库和按退款单号回调匹配，再处理 HIS 同步事务拆分、号源计数、住院/核酸状态一致性。

## P0 高危问题

### 1. 支付宝异步回调未见验签

位置：

- `hospital-app/src/main/java/com/hospital/server/controller/PayRecordController.java:69`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:842`

`paymentAlipayCallback` 仅从 `request.getParameterMap()` 读取参数，检查 `trade_status` 是否为 `TRADE_FINISHED` 或 `TRADE_SUCCESS`，然后解析 `body.payRecordId`、`body.serviceTypeTargetId` 并调用 `paymentCallbackHandle`。

审查中未看到 `AlipaySignature.rsaCheck...` 或等价验签逻辑，也未看到对 `app_id`、`seller_id`、`out_trade_no`、`total_amount` 的本地校验。

影响：如果该接口公网可达，伪造请求可能把任意可猜测的 `payRecordId` 标记为已支付，并触发 HIS 同步和消息发送。

### 2. 微信/支付宝回调未校验本地订单号和金额

位置：

- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:230`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:260`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:865`
- `hospital-common/src/main/resources/mapping/PayRecordMapper.xml:37`

微信回调拿到了 `notifyResult.getOutTradeNo()`，但 `paymentCallbackHandle` 没有与 `payRecord.getOutTradeNo()` 比较。支付宝回调传入的是 `trade_no`，不是 `out_trade_no`。两类回调均未将渠道返回金额与 `t_pay_record.pay_amount` 比对。

`updateToPaymentSucceed` 只按 `id` 和 `pay_state=0` 更新：

```sql
UPDATE t_pay_record
SET pay_state = 1,
    pay_time = #{paymentSucceedDate},
    agt_ord_num = #{transactionId}
WHERE id = #{payRecordId} and pay_state=0
```

影响：即使渠道回调签名有效，也无法防止错订单、错金额、错 `attach/body` 的回调把本地支付记录置为成功。

### 3. 支付取消接口被放行且无归属校验

位置：

- `hospital-app/src/main/java/com/hospital/server/config/security/WebSecurityConfig.java:52`
- `hospital-app/src/main/java/com/hospital/server/controller/PayRecordController.java:62`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:413`

`/api/pay_record/payment_cancel` 在 Spring Security ignored paths 中，控制器只接收 `payRecordId`，服务层只校验支付记录存在且 `pay_state=0`，没有认证用户，也没有校验记录是否属于当前用户。

影响：未认证请求可按 ID 取消他人的未支付记录。挂号支付场景还会修改挂号状态和号源计数。

### 4. 取消未支付挂号时号源锁定数疑似写反

位置：

- `hospital-common/src/main/resources/mapping/ScheduleDetailMapper.xml:37`
- `hospital-common/src/main/resources/mapping/ScheduleDetailMapper.xml:44`
- `hospital-common/src/main/resources/mapping/ScheduleDetailMapper.xml:50`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:421`

挂号创建时：`lock_num = lock_num + 1`，`remain_num = remain_num - 1`。  
支付成功时：`lock_num = lock_num - 1`。  
取消时如果 `updateLockNum=true`，SQL 却执行 `lock_num = lock_num + 1`。

这与“释放锁定号源”的语义相反。对比超时解锁 SQL `timeoutUnlock`，其逻辑是 `remain_num + 1` 且 `lock_num - 1`。

影响：用户取消越多，锁定号源可能越多，导致号源统计污染。

## P1 重要问题

### 5. 微信 MP/H5 与小程序支付回调固定使用 `wxPayService` 解析

位置：

- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:204`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:230`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:455`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:654`

创建订单时根据 `WXAPPType` 选择 `mpPayService` 或 `wxPayService`。但支付回调和退款回调固定用 `wxPayService.parse...`。

影响：如果 MP/H5 与小程序使用不同 appid、商户号或密钥，回调验签/退款通知解析可能失败，或出现配置错用。

### 6. 微信退款结果处理疑似写反

位置：

- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:584`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:531`

`wxRefund` 中 `resultCode == SUCCESS` 时放入的是 `errCode`、`errCodeDes`；非成功分支才放 `refundId`。但上层在成功后返回 `refundResult.get("refundId")`。

影响：微信退款实际受理成功后，上层可能拿到 `null` 退款单号，影响 HIS/管理端对账与排查。

### 7. 退款回调可能早于本地退款记录提交

位置：

- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:520`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:544`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:647`

当前流程是先调用渠道退款，再插入 `RefundRecord`。微信退款回调则要求先通过 `pay_record_id` 查到退款记录。

影响：如果渠道回调快于本地事务提交，合法退款回调会因“退款记录信息未找到”失败，退款状态可能长期停留在处理中。

### 8. 退款回调只按 `pay_record_id LIMIT 1` 查记录

位置：

- `hospital-common/src/main/resources/mapping/RefundRecordMapper.xml:57`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:647`

退款回调没有按 `refund_trade_no`、`out_refund_no` 或渠道退款单号匹配，只取同一支付记录下第一条退款记录。

影响：多次退款、部分退款或重复退款场景下，可能更新错退款记录。

### 9. 通用退款方法缺少重复退款总额控制

位置：

- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:483`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/HisRefundService.java:115`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/RegisterRecordService.java:554`

`RegisterRecordService.refund` 会先查 `RefundRecord` 阻止重复退款，但 `PayRecordService.refund` 本身没有检查已有退款记录或累计退款金额。`HisRefundService` 直接调用通用退款方法。

影响：HIS 退款入口或并发请求可能触发重复退款、超额累计退款或重复退款记录。

### 10. 支付成功处理与 HIS 外部调用在同一事务流程中

位置：

- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:271`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:283`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:302`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:314`

`paymentCallbackHandle` 先将支付记录置成功，再调用门诊/住院/挂号 HIS 同步和消息发送。外部 HIS 调用无法随本地事务回滚。

影响：如果 HIS 成功但后续本地更新失败并回滚，支付渠道重试回调时可能再次调用 HIS，导致重复同步、重复缴费登记或本地状态与 HIS 状态不一致。

### 11. 住院支付成功未见本地住院记录置支付成功

位置：

- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:301`
- `hospital-common/src/main/resources/mapping/InpatientRecordMapper.xml`

住院分支只调用 `zyPaySyncHis(payRecordId)` 并发消息。仓库中存在 `InpatientRecordMapper.updateToPaymentSucceed`，但该支付成功分支未见调用。

影响：`t_pay_record` 可能已支付，HIS 也可能已同步，但 `t_inpatient_record` 本地记录仍未标记为已支付。

### 12. 核酸支付复用门诊支付类型，可能因 ID 重叠误走门诊路径

位置：

- `hospital-app/src/main/java/com/hospital/server/service/weapp/TestCovid19Service.java:165`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:275`

核酸支付创建时使用 `payType=1`，与门诊缴费相同。回调处理时先通过 `outpatientRecordService.getById(serviceTypeTargetId)` 判断，如果查不到才查 `CovidTestRecord`。

影响：如果 `OutpatientRecord.id` 与 `CovidTestRecord.id` 重叠，核酸支付可能被当成门诊缴费处理，导致 HIS 同步路径和消息错误。

## P2 中风险问题

### 13. 超时关闭使用 `pay_state=3`，语义与退款混用

位置：

- `hospital-common/src/main/resources/mapping/PayRecordMapper.xml:108`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:264`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:615`

`closeTimeoutPayRecord` 将 15 分钟未支付记录置为 `pay_state=3`。但回调中 `pay_state=1 || pay_state=3` 会直接返回，退款成功也使用 `pay_state=3`。

影响：超时未支付和已退款状态混淆；如果真实支付回调晚到，会被当成已处理跳过。挂号场景也没有同步释放号源。

### 14. 支付查询接口返回 boolean 语义不清

位置：

- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:320`
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:769`

`paymentWxCheck` / `paymentAliCheck` 在 `payState != 0` 或支付方式不匹配时直接返回 `true`。这并不一定表示“支付成功”，也可能是取消、退款、无需处理。

影响：调用方如果把 `true` 理解为已支付，可能误导前端或业务流程。

### 15. 支付/退款金额转分存在截断风险

位置：

- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java:569`

退款金额使用 `amount.multiply(BigDecimal.valueOf(100L)).intValue()`，没有显式 `setScale(0, RoundingMode...)` 或校验小数位。

影响：如果数据库金额超过两位小数，可能被静默截断，导致退款金额差 1 分。

## 已有正向控制

- `PayRecordMapper.updateToPaymentSucceed` 带 `pay_state=0` 条件，有基本幂等保护。
- 微信/支付宝创建支付时都会保存 `outTradeNo`，并在 `attach/body` 中携带 `payRecordId`，便于追踪。
- `RegisterRecordService.refund` 对挂号退款有 `RefundRecord` 已存在检查，可阻止部分重复退款。
- 支付回调集中在 `PayRecordService.paymentCallbackHandle`，状态入口比较集中，便于重构。

## 建议修复顺序

1. 支付宝回调增加官方验签，并校验 `app_id`、`seller_id`、`out_trade_no`、`total_amount`、`trade_status`。
2. 微信回调在解析成功后校验 `appid`、`mch_id`、`out_trade_no`、`total_fee` 与本地 `PayRecord` 完全一致。
3. `paymentCallbackHandle` 必须使用 `payRecordId + outTradeNo + amount + payModel` 共同确认订单身份，不能只信 `payRecordId`。
4. 移除 `/api/pay_record/payment_cancel` 的公开放行，或至少要求登录并校验 `payRecord.userId == 当前用户`。
5. 修正 `ScheduleDetailMapper.updateNumByRegisterCancel` 中 `lock_num` 的方向，取消锁定应减少锁定数。
6. 退款前先创建 pending `RefundRecord`，渠道回调按 `refund_trade_no/out_refund_no` 定位记录。
7. 在通用 `PayRecordService.refund` 内部增加重复退款和累计退款金额校验，不依赖外层服务。
8. 将支付成功落库与 HIS 同步拆开：先原子标记支付成功并提交，再通过可重试、幂等的任务同步 HIS。
9. 拆分核酸支付类型或在回调 attach/body 中显式携带业务类型，避免通过 ID 探测业务表。
10. 统一支付状态枚举语义，超时关闭不要复用退款状态。

## 后续建议验证

- 查数据库结构，确认 `t_pay_record.out_trade_no`、`t_refund_record.refund_trade_no` 是否有唯一索引。
- 补充重复回调、错金额回调、错订单回调、退款回调早到、取消接口越权、核酸/门诊 ID 重叠的测试。
- 对账任务应覆盖“渠道已支付但本地关闭”“渠道已退款但本地处理中”“HIS 已同步但本地回滚”等异常状态。

## 支付链路索引

### 核心文件

- `hospital-app/src/main/java/com/hospital/server/controller/PayRecordController.java`：微信/支付宝支付回调、退款回调、支付查询、取消接口。
- `hospital-app/src/main/java/com/hospital/server/service/weapp/PayRecordService.java`：支付单创建、回调成功处理、主动查单、取消、退款、退款回调、超时关闭、医保支付信息保存。
- `hospital-app/src/main/java/com/hospital/server/service/weapp/RegisterRecordService.java`：挂号创建、重新支付、挂号退款、号源释放、零元挂号。
- `hospital-app/src/main/java/com/hospital/server/service/weapp/OutpatientRecordService.java`：门诊待缴费、医保预结算、门诊支付单创建、门诊支付明细。
- `hospital-app/src/main/java/com/hospital/server/service/weapp/InpatientRecordService.java`：住院押金支付。
- `hospital-app/src/main/java/com/hospital/server/service/weapp/TestCovid19Service.java`：核酸/检测支付与零元支付分支。
- `hospital-app/src/main/java/com/hospital/server/service/weapp/HisRefundService.java`：HIS 侧发起挂号、门诊、住院、核酸退款。
- `hospital-app/src/main/java/com/hospital/server/service/weapp/HisSyncService.java`：支付成功后同步 HIS、退款后取消挂号同步。
- `hospital-app/src/main/java/com/hospital/server/task/SyncHisStatusTask.java`：定时同步未同步的支付/退款状态到 HIS。
- `hospital-app/src/main/java/com/hospital/server/task/ReleaseLockedRegisterSourceTask.java`：定时释放超时锁定号源。
- `hospital-common/src/main/resources/mapping/PayRecordMapper.xml`：支付成功、取消、退款、超时关闭 SQL。
- `hospital-common/src/main/resources/mapping/RefundRecordMapper.xml`：退款记录查询和状态更新 SQL。
- `hospital-common/src/main/resources/mapping/ScheduleDetailMapper.xml`：挂号锁号、支付成功扣锁、取消/超时释放号源 SQL。

### 挂号支付流程

1. `RegisterRecordService.create(...)` 创建 `t_register_record`，调用 `ScheduleDetailMapper.updateNumByRegister` 锁号。
2. 有费用时按登录类型创建支付单：微信走 `PayRecordService.createWithWepay(...)`，支付宝走 `PayRecordService.createWithAlipay(...)`。
3. 微信回调 `/api/pay_record/payment_wx_callback` 或支付宝回调 `/api/pay_record/paymentAlipayCallback` 进入 `paymentCallbackHandle(...)`。
4. `paymentCallbackHandle(...)` 将 `t_pay_record.pay_state` 置成功，再更新挂号记录为支付成功，扣减锁定数，调用 `HisSyncService.registerSyncHis(...)`。
5. 用户取消挂号时走 `RegisterRecordService.refund(...)`，再调用 `PayRecordService.refund(...)` 或直接取消零元挂号。

### 门诊支付流程

1. `OutpatientRecordService.paymentNew(...)` 从 HIS 拉取待缴费项目，并生成/复用 `t_outpatient_record`。
2. 支付宝医保支付会先调用 `PayRecordService.handleMedicalInsurance(...)` 做医保预结算，再 `saveAliCommerceMedicalInfo(...)` 保存医保金额字段。
3. 创建支付单后，回调进入 `paymentCallbackHandle(...)`。
4. 回调中先尝试按 `serviceTypeTargetId` 查 `OutpatientRecord`，命中则更新门诊记录支付状态，调用 `HisSyncService.mzPaySyncHis(...)`。
5. 未命中门诊记录时，尝试按同一 ID 查 `CovidTestRecord`，命中则按核酸路径同步 HIS。

### 住院支付流程

1. `InpatientRecordService.payment(...)` 写入住院缴费记录并创建支付单。
2. 回调进入 `paymentCallbackHandle(...)` 的住院分支。
3. 当前分支调用 `HisSyncService.zyPaySyncHis(...)` 并发送住院支付消息；需要重点确认本地 `t_inpatient_record.status/pay_time` 是否在所有路径都被正确更新。

### 核酸/检测支付流程

1. `TestCovid19Service.create(...)` 写入 `t_covid19test_record`。
2. 当前只实现微信支付；支付宝支付分支直接抛“支付宝支付未实现”。
3. 金额为 0 时直接生成随机交易号并调用 `paymentCallbackHandle(...)`，不经过真实支付渠道。
4. 非零支付回调时，因 `payType=1` 与门诊缴费共用，依赖 `serviceTypeTargetId` 在门诊表/核酸表之间探测业务类型。

### 退款流程

1. App 用户取消挂号走 `RegisterRecordService.refund(...)`；HIS 发起退款走 `HisRefundService`。
2. 通用退款落在 `PayRecordService.refund(...)`。
3. 微信退款由 `wxRefund(...)` 发起，回调到 `/api/pay_record/refund_wx_callback/{payRecordId}`。
4. 支付宝退款由 `aliPayRefund(...)` 发起，当前报告范围内未看到支付宝退款异步回调处理。
5. 退款成功后更新 `t_refund_record.refund_status` 和 `t_pay_record.pay_state`；挂号退款后再由 HIS 同步任务处理取消挂号。

## 支付 SDK 最佳实践对照清单

### 1. 回调先验签，后执行业务

微信支付 API v3 推荐基于原始 body 和请求头构造验签参数，由 SDK 的通知解析器完成签名验证和解密；验签失败必须拒绝处理。支付宝异步通知必须使用官方 `AlipaySignature` 对完整参数集验签。

对照当前代码：

- 微信路径使用 `wxPayService.parseOrderNotifyResult(...)`，但仍需确认 MP/H5 与小程序使用的商户配置是否正确选择。
- 支付宝路径未见 `AlipaySignature.rsaCheck...`，这是当前最需要优先补齐的 SDK 规范差距。

参考：

- `https://github.com/wechatpay-apiv3/wechatpay-java/blob/main/core/src/main/java/com/wechat/pay/java/core/notification/NotificationParser.java`
- `https://github.com/wechatpay-apiv3/wechatpay-java/blob/main/README.md`
- `https://github.com/alipay/alipay-sdk-java-all/blob/master/v2/README.md`
- `https://github.com/alipay/alipay-sdk-java-all/blob/master/v3/README.md`

### 2. 回调必须校验订单号、金额、商户号、应用号

支付平台通知只说明“某个渠道订单成功”，业务系统还必须确认它对应本地订单，且金额、币种、商户号、应用号一致。

对照当前代码：

- 当前 `paymentCallbackHandle(...)` 只按 `payRecordId` 更新，不校验 `outTradeNo` 和金额。
- 支付宝回调传入的是 `trade_no`，不是本地订单号 `out_trade_no`。

应补齐：

- 微信：校验 `appid`、`mch_id`、`out_trade_no`、`total_fee`。
- 支付宝：校验 `app_id`、`seller_id`、`out_trade_no`、`total_amount`、`trade_status`。

### 3. 支付成功处理必须幂等

回调、主动查单、定时补偿可能同时到达。支付成功更新应使用数据库条件更新或乐观锁，并保证外部副作用不会重复执行。

当前已有控制：

- `PayRecordMapper.updateToPaymentSucceed` 带 `pay_state=0` 条件。

当前不足：

- 支付成功后立即调用 HIS 和消息发送，若事务或外部调用异常，可能出现重复 HIS 同步或本地状态半完成。
- 超时关闭/取消后的晚到成功回调会被跳过，可能产生“渠道已扣款，本地已关闭”。

### 4. 退款必须用退款单号做幂等键

退款不是“发起成功即退款完成”。应先创建 pending 退款单，再用商户退款单号向渠道发起退款，回调按退款单号定位记录，并校验退款金额和原支付单。

对照当前代码：

- `PayRecordService.refund(...)` 先调用渠道退款，再插入 `RefundRecord`。
- `refundWxCallback(...)` 只按 `pay_record_id LIMIT 1` 找退款记录。
- 通用退款方法没有累计退款金额校验。

### 5. 回调响应必须与处理结果一致

支付平台通常会在业务方非成功响应时重试。业务方只有在本地事务提交成功、状态可恢复时才应返回成功；验签失败、金额不一致、订单不一致应返回失败并记录告警。

对照当前代码：

- 微信支付回调异常时返回 `WxPayNotifyResponse.fail(...)`，方向正确。
- 支付宝回调异常时 controller 抛 `RuntimeException`，没有显式返回支付宝规范的失败文本；成功时返回 `success`。

### 6. 主动查单不能替代回调校验

主动查单适合做前端轮询和补偿，但不能因为查询接口返回 `true` 就认定支付成功。最好返回明确状态枚举，而不是 boolean。

对照当前代码：

- `paymentWxCheck(...)` / `paymentAliCheck(...)` 在非待支付状态时直接返回 `true`，语义是“无需继续处理”，不等价于“已支付成功”。

### 7. 金额转分必须显式校验精度

支付和退款金额应统一使用两位小数，并在转分时明确四舍五入或拒绝非法精度，不能直接 `intValue()` 截断。

对照当前代码：

- 下单金额使用 `setScale(2, RoundingMode.HALF_UP)`，方向较好。
- 退款金额使用 `amount.multiply(100).intValue()`，存在静默截断风险。

## 新增待核查点

- `CloseTimeOutPayRecordTask` 在当前源码中未看到完整 `@Scheduled` 方法，但 `PayRecordService.autoCloseTimeoutPay()` 和 mapper SQL 已存在；需要确认运行包中是否实际启用超时关闭。
- `PayStatusEnum` 与 SQL 更新值需要逐项核对：`updatePayStateToCancel`、`updatePayStateToRefund`、`closeTimeoutPayRecord` 是否与枚举语义一致。
- `reWithWepay(...)` / `reWithAlipay(...)` 仅更新 `out_trade_no`，未更新 `pay_time`；若超时关闭按旧 `pay_time` 判断，重新支付单可能被提前关闭。
- 支付宝医保/保险支付使用 `payModel=3`，但 `PayModelEnum` 需要确认是否定义该值；如果枚举未定义，应补齐并统一所有查询逻辑。
