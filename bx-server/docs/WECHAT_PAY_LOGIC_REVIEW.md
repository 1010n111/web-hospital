# hospital-app 微信支付逻辑专项审查报告

审查时间：2026-06-01  
审查范围：`hospital-app` 中微信支付相关的下单、支付回调、主动查单、重新支付、取消、退款、退款回调、支付状态落库、相关 MyBatis XML 与安全放行配置。  
审查方式：静态源码审查 + 专家复核；未修改业务代码，未运行外部支付接口或集成测试。  
敏感信息处理：审查发现配置文件中存在微信支付商户配置项，但本文仅记录配置项名称，不摘录任何商户号、商户密钥或证书路径具体值。

## 总体结论

当前微信支付链路存在多处高风险问题，优先级最高的是支付状态枚举与 SQL 写入值不一致、微信退款结果处理逻辑疑似写反、公众号/小程序支付配置在创建订单与回调/查单阶段不一致。这些问题会直接影响退款状态、取消状态、公众号支付回调与主动查单、退款单号保存和后续 HIS 同步/对账。

建议先处理以下四类问题：

1. 统一 `pay_state` 数值语义，避免取消、超时、退款互相混用。
2. 修正微信退款响应映射，确保成功时保存并返回微信退款单号，失败时保留错误码和错误描述。
3. 让支付回调、主动查单、退款回调使用与下单/退款发起时一致的 `WxPayServiceImpl` 配置。
4. 在微信回调中补齐本地订单号、金额、appid、mch_id 等一致性校验，不能只依赖 `attach.payRecordId`。

## 微信支付链路概览

### 配置与依赖

- `hospital-app/pom.xml` 使用 `weixin-java-miniapp`、`weixin-java-mp`、`weixin-java-pay`、`weixin-java-common`，版本为 `4.0.4.B`。
- `hospital-app/src/main/java/com/xinhis/hospital/config/weixin/WeixinConfiguration.java` 定义两个支付客户端：
  - `mpPayService`：使用公众号 `weixin.mp.appid`。
  - `wxPayService`：使用小程序 `weixin.weapp.appid`。
- 两个客户端共用 `weixin.pay.mchid`、`weixin.pay.mchkey`、`weixin.pay.mchCertFile`，签名方式均为 `MD5`。
- 多个 `application-*.properties` 中存在 `weixin.pay.mchid`、`weixin.pay.mchkey`、`weixin.pay.mchCertFile`、`weixin.pay.callbackDomain` 配置项；`mchkey` 属于支付密钥，不应进入源码仓库。

### 下单入口

- 挂号：`RegisterRecordService.create/createBooking/repay` 调用 `PayRecordService.createWithWepay` 或 `reWithWepay`。
- 门诊缴费：`OutpatientRecordService.payment/paymentNew` 调用 `createWithWepay`。
- 住院缴费：`InpatientRecordService.payment` 调用 `createWithWepay`。
- 核酸/检测支付：`TestCovid19Service.create` 调用 `createWithWepay`。

`PayRecordService.createWithWepay` 会根据 `WXAPPType` 选择 `mpPayService` 或 `wxPayService` 创建 JSAPI 订单，并在 `attach` 中写入 `payRecordId`、`serviceTypeTargetId`。

### 回调、查单、退款入口

- 微信支付回调：`PayRecordController.paymentWxCallback` -> `PayRecordService.paymentWxCallback`。
- 微信主动查单：`PayRecordController.paymentWxCheck` -> `PayRecordService.paymentWxCheck`。
- 微信退款发起：`PayRecordService.refund` -> `wxRefund`。
- 微信退款回调：`PayRecordController.refundWxCallback` -> `PayRecordService.refundWxCallback`。

## P0 高危问题

### 1. `pay_state` 枚举与 SQL 写入值冲突，退款/取消/超时语义混乱

位置：

- `hospital-common/src/main/java/com/xinhis/hospital/enums/PayStatusEnum.java:7`
- `hospital-common/src/main/resources/mapping/PayRecordMapper.xml:76`
- `hospital-common/src/main/resources/mapping/PayRecordMapper.xml:108`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:906`

`PayStatusEnum` 定义：`INIT=0`、`SUCCESS=1`、`FAIL=2`、`CANCEL=3`、`REFUND=4`。但实际 SQL/代码写入并不一致：

- `updatePayStateToRefund` 名称表示退款，却写入 `pay_state = 3`。
- `closeTimeoutPayRecord` 将 15 分钟未支付记录也写入 `pay_state = 3`。
- `updateStateToCancel` 名称表示取消，却把实体设置为 `payState=4`。
- `refundWxCallback` 成功后调用 `updatePayStateToRefund`，因此退款成功会落成 `3`，与枚举中的 `REFUND=4` 不一致。

影响：

- 已退款、已取消、已超时可能互相混淆。
- 管理端列表、统计、对账、HIS 同步、消息通知可能读取到错误状态。
- 退款成功记录可能按“已取消/已超时”处理，取消记录可能被误认为“已退款”。
- 后续回调幂等判断依赖数字状态，会因为状态语义错乱变得不可预测。

结论：强证据问题，应作为最高优先级修复。修复前需要先确认数据库中历史 `pay_state=3/4` 的真实业务含义，避免直接改代码造成历史数据解释反转。

### 2. 微信退款结果处理疑似写反，成功退款可能丢失 `refundId`

位置：

- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:536`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:559`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:506`

`wxRefund` 中对 `WxPayRefundResult` 的映射逻辑为：

- 始终写入 `resultCode`。
- 当 `resultCode == SUCCESS` 时，写入 `errCode`、`errCodeDes`。
- 当 `resultCode != SUCCESS` 时，写入 `refundId`。

但上层 `refund` 在 `resultCode == SUCCESS` 时插入退款记录，并返回 `refundResult.get("refundId")`。

这导致成功路径没有保存 `refundId`，失败路径反而尝试保存 `refundId`，逻辑方向与调用方期待相反。

影响：

- 微信退款受理成功后，上层可能拿到 `null` 退款单号。
- HIS 取消挂号同步、后台对账、问题排查无法可靠关联微信退款单。
- 失败原因可能没有被正确保留，排障信息不足。

结论：强证据问题，应优先修正成功/失败字段映射。

### 3. 公众号/小程序下单按类型选择服务，但支付回调固定使用小程序 `wxPayService`

位置：

- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:166`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:179`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:195`
- `hospital-app/src/main/java/com/xinhis/hospital/config/weixin/WeixinConfiguration.java:86`
- `hospital-app/src/main/java/com/xinhis/hospital/config/weixin/WeixinConfiguration.java:106`

创建订单时，`createWithWepay` 根据 `WXAPPType` 在 `mpPayService` 与 `wxPayService` 之间选择：

- `WXAPPType.MP` 使用 `mpPayService`，对应公众号 appid。
- 其他情况使用 `wxPayService`，对应小程序 appid。

但支付回调 `paymentWxCallback` 固定调用 `wxPayService.parseOrderNotifyResult(xmlResult)`。也就是说，公众号支付订单的异步通知不会用公众号支付客户端解析。

影响：

- 如果库在解析通知时校验 appid，公众号支付回调可能失败。
- 即便当前库主要按商户密钥验签，代码也失去了“用哪个配置下单，就用哪个配置验回调”的一致性保证。
- 当未来公众号/小程序商户号、密钥、证书分离时，该问题会直接变成生产故障。

结论：强设计风险，运行时失败程度取决于 `weixin-java-pay 4.0.4.B` 的通知解析校验细节。

### 4. 微信主动查单固定使用小程序 `wxPayService`，公众号订单可能查不到或误判

位置：

- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:310`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:312`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:354`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:357`

`paymentWxCheck` 与 `checkWxPayResult` 都通过 `wxPayService.queryOrder` 查询订单，没有根据原订单的 `WXAPPType`、用户来源或本地记录选择 `mpPayService`。

这比回调解析问题更容易造成实际故障：主动查单请求会携带当前客户端配置中的 appid/商户签名。公众号订单如果用小程序 appid 去查询，可能返回订单不存在、签名/参数错误，或导致本地误判支付失败。

影响：

- 公众号/H5 支付订单无法通过主动查询恢复状态。
- 重新支付、门诊待缴费去重、挂号退款前状态检查可能得到错误结果。
- 本地可能把真实已支付订单当作失败/未支付处理。

结论：强证据问题，应与回调配置一致性一起修正。

## P1 重要问题

### 5. 微信回调未校验本地订单号、金额、appid、mch_id

位置：

- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:195`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:199`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:210`
- `hospital-common/src/main/resources/mapping/PayRecordMapper.xml:37`

微信支付回调解析后，代码只从 `attach` 中取 `payRecordId`、`serviceTypeTargetId`，然后调用 `paymentCallbackHandle`。虽然日志中记录了 `notifyResult.getOutTradeNo()`，但没有看到以下校验：

- `notifyResult.outTradeNo` 是否等于本地 `PayRecord.outTradeNo`。
- 微信回调金额是否等于本地 `PayRecord.payAmount`。
- 回调中的 appid、mch_id 是否匹配本地支付渠道配置。
- 当前 `payRecordId` 是否确实属于该 `out_trade_no` 和支付方式。

`updateToPaymentSucceed` 只按 `id` 和 `pay_state=0` 更新支付状态。

影响：

- 即使签名有效，也无法防止错订单、错金额、错 attach 内容把本地记录置为已支付。
- 当公众号/小程序共用商户密钥时，错误 appid 来源更难被发现。
- 对账时可能出现渠道订单与本地订单不一致。

结论：强风险。微信官方支付通知处理通常要求验签后继续核对订单号、金额、商户号和业务单状态。

### 6. 微信退款回调固定使用小程序 `wxPayService` 解析

位置：

- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:551`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:553`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:555`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:631`

发起退款时，`wxRefund` 会根据 `user.source` 选择 `mpPayService.refund` 或 `wxPayService.refund`。但退款回调 `refundWxCallback` 固定调用 `wxPayService.parseRefundNotifyResult(xmlResult)`。

影响：

- 公众号退款通知可能不会用发起退款时的配置解析。
- 如果未来公众号和小程序的支付密钥/证书拆分，退款回调会失败。
- 当前两个服务共用商户密钥和证书，可能暂时掩盖问题，但配置一致性仍然错误。

结论：中高风险，建议与支付回调一起按原支付渠道选择解析服务。

### 7. 退款记录在调用微信退款成功后才插入，存在回调早到窗口

位置：

- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:499`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:507`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:519`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:623`

当前流程是先调用 `wxRefund`，当返回 `SUCCESS` 后再插入 `RefundRecord`。退款回调处理时又要求先通过 `pay_record_id` 查到退款记录。

如果微信退款回调早于本地事务提交，或本地插入退款记录失败，合法回调会因为“退款记录信息未找到”而失败。

影响：

- 微信侧退款已受理/成功，但本地退款记录缺失或状态长时间停留处理中。
- 后续 HIS 取消同步、消息通知、后台查询与实际资金状态不一致。

结论：强风险。更稳妥的流程是先创建 pending 退款记录，再调用渠道退款，回调按退款单号精确更新。

### 8. 退款回调只按 `pay_record_id LIMIT 1` 查记录，无法可靠支持重试/部分退款

位置：

- `hospital-common/src/main/resources/mapping/RefundRecordMapper.xml:57`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:623`

`RefundRecordMapper.selectByPayId` 使用 `pay_record_id` 查询并 `LIMIT 1`，退款回调未按微信回调中的 `out_refund_no`、`refund_id` 或本地 `refund_trade_no` 精确匹配。

影响：

- 同一支付单多次退款、部分退款、失败后重试时，可能更新错退款记录。
- 重复回调无法准确对应具体退款请求。
- 当前实现等价于“一个支付单只允许一条退款记录”的隐含假设，但这个假设没有在通用 `PayRecordService.refund` 内强制保证。

结论：强风险，至少应在报告/设计中明确单次全额退款限制；如需支持重试或部分退款，应按退款单号定位。

### 9. 支付成功回调幂等保护与枚举状态不一致，正确性过度依赖 SQL 条件

位置：

- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:231`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:239`
- `hospital-common/src/main/resources/mapping/PayRecordMapper.xml:37`

`paymentCallbackHandle` 在服务层只跳过 `pay_state == 1` 或 `pay_state == 3`，没有按 `PayStatusEnum` 完整处理 `REFUND=4`、`FAIL=2`、`CANCEL=3` 等状态。最终 `updateToPaymentSucceed` 依靠 `WHERE pay_state=0` 阻止非初始化状态被改为成功。

影响：

- 服务层语义与 SQL 保护不一致，代码可读性和维护安全性差。
- 如果未来修改 SQL 条件，可能破坏幂等保护。
- 在当前状态值已混乱的情况下，回调跳过条件会进一步放大误判。

结论：中高风险。应先统一状态值，再让服务层判断与 SQL 条件保持同一语义。

### 10. 支付成功落库与 HIS 外部调用在同一事务链路内，存在最终一致性风险

位置：

- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:239`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:252`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:271`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:283`

`paymentCallbackHandle` 是 `@Transactional` 方法。微信支付成功后，代码先更新本地 `t_pay_record`，随后在同一业务流程中调用门诊、住院、挂号等 HIS 同步方法，并继续更新业务表、发送消息。

外部 HIS 调用无法随本地数据库事务回滚。如果 HIS 调用成功后，本地后续 SQL 或消息流程抛异常导致事务回滚，微信可能重试回调，本地也可能再次调用 HIS。

影响：

- 本地支付状态、业务表状态与 HIS 状态可能不一致。
- 重复回调或主动查单补偿时，可能重复触发 HIS 缴费/挂号同步。
- 故障恢复依赖人工排查或后续定时同步，缺少明确的 outbox/重试边界。

结论：中高风险。支付资金状态落库应尽量先原子提交，HIS 同步应具备独立幂等键、可重试记录和失败补偿机制。

## P2 中风险问题

### 11. 超时关闭逻辑未被定时任务调用，且写入状态与退款/取消冲突

位置：

- `hospital-app/src/main/java/com/xinhis/hospital/task/CloseTimeOutPayRecordTask.java:10`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:590`
- `hospital-common/src/main/resources/mapping/PayRecordMapper.xml:108`

`CloseTimeOutPayRecordTask` 当前没有 `@Scheduled` 方法调用 `autoCloseTimeoutPay`；`autoCloseTimeoutPay` 对应的 SQL 又会把超时未支付记录写成 `pay_state=3`。

影响：

- 未支付记录可能不会按预期自动关闭。
- 如果未来启用该任务，超时关闭会与退款/取消状态继续混用。

结论：中风险。启用前必须先统一 `pay_state` 语义。

### 12. 微信退款金额转分使用 `intValue()`，存在小数截断风险

位置：

- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:544`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:545`

退款金额通过 `amount.multiply(BigDecimal.valueOf(100L)).intValue()` 转成分，没有显式校验金额最多两位小数，也没有指定舍入策略。

影响：

- 如果数据库金额存在超过两位小数，可能被静默截断。
- 极端情况下退款金额与原订单金额差 1 分，影响渠道受理或对账。

结论：中风险。支付下单使用 `setScale(2, HALF_UP)` 后再 `yuanToFen`，退款路径应保持同等精度策略。

### 13. 微信回调接口安全放行是必要配置，但业务校验必须更严格

位置：

- `hospital-app/src/main/java/com/xinhis/hospital/config/security/WebSecurityConfig.java:56`
- `hospital-app/src/main/java/com/xinhis/hospital/config/security/WebSecurityConfig.java:57`
- `hospital-app/src/main/java/com/xinhis/hospital/config/security/WebSecurityConfig.java:60`

`/api/pay_record/payment_wx_callback` 与 `/api/pay_record/refund_wx_callback/**` 被 Spring Security 忽略。支付平台回调通常需要公网免登录访问，因此放行本身可以理解。

但放行后，业务层必须完成签名、appid、mch_id、订单号、金额、状态和退款单号校验。当前微信回调虽然调用了 `weixin-java-pay` 的解析方法，但本地订单号/金额/渠道配置校验不足。

影响：

- 外部可访问接口的安全性完全依赖回调解析与业务校验。
- 一旦服务配置错用或本地订单校验缺失，攻击面较大。

结论：中风险，放行可保留，但必须补齐业务身份校验。

### 14. `callbackDomain` 配置存在 HTTP 方案的运行风险

位置：

- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:166`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java:548`
- `hospital-app/src/main/resources/application-*.properties`

支付通知地址和退款通知地址都由 `weixin.pay.callbackDomain` 拼接生成。审查中看到多个 profile 中该配置使用 `http` 方案。本文不摘录具体域名和配置值。

影响：

- 如果部署环境、微信支付产品规则或网关策略要求 HTTPS，通知可能无法可靠送达或存在传输链路风险。
- 即使当前 V2 XML/MD5 接口可运行，公网支付回调仍建议使用 HTTPS，并保证反向代理不会改写通知路径或丢弃必要请求内容。

结论：中风险。建议按实际微信支付产品版本和商户平台配置核实回调 URL 要求，并统一迁移到 HTTPS。

## 外部规则对照

当前代码使用的是 `weixin-java-pay 4.0.4.B` 的 V2 风格 XML/MD5 接口：`WxPayUnifiedOrderRequest`、`WxPayOrderNotifyResult`、`WxPayRefundNotifyResult`、`WxPayRefundRequest`。因此修复时应先确认仍沿用 V2，还是计划升级到 V3。

无论 V2/V3，以下规则都应作为审计基线：

- 支付通知和退款通知可能重复推送，本地处理必须幂等。
- 通知验签/解密成功后，仍需校验本地订单号、金额、商户号、应用标识和订单状态。
- `out_trade_no` 应在商户号维度保持唯一；`out_refund_no` 应在退款维度保持唯一。
- 金额应使用最小货币单位或明确的两位小数转分策略，避免浮点和静默截断。
- 通知处理成功必须返回微信 SDK/官方要求的成功响应，否则微信会重试。
- 退款通知应按退款单号精确匹配，并核对退款金额，不能只按支付单取第一条退款记录。

参考官方页面：

- 微信支付 API V3 介绍：`https://pay.weixin.qq.com/doc/global/v3/en/4012357105`
- 签名生成：`https://pay.weixin.qq.com/doc/global/v3/en/4012357147`
- 签名验证：`https://pay.weixin.qq.com/doc/global/v3/en/4012357149`
- 支付结果通知：`https://pay.weixin.qq.com/doc/global/v3/en/4012356564`
- 退款通知：`https://pay.weixin.qq.com/doc/global/v3/en/4013989758`
- 下单接口总览：`https://pay.weixin.qq.com/doc/global/v3/en/4012356518`

## 已有正向控制

- 微信下单通过 `weixin-java-pay` 生成预支付参数，避免手写签名。
- 支付回调解析使用 `parseOrderNotifyResult`，退款回调解析使用 `parseRefundNotifyResult`，具备基础签名/解密能力。
- `updateToPaymentSucceed` 带 `pay_state=0` 条件，对重复支付回调有基础幂等保护。
- 下单时保存本地 `PayRecord`，并在 `attach` 中携带 `payRecordId`、`serviceTypeTargetId`，便于业务回调定位。
- `RegisterRecordService.refund` 在挂号退款入口有 `RefundRecord` 已存在检查，可阻止部分重复退款。

## 建议修复顺序

1. 先梳理并冻结 `t_pay_record.pay_state` 字典，确认历史数据中 `3` 和 `4` 的真实含义，再统一枚举、XML、服务层写入值和查询展示逻辑。
2. 修正 `wxRefund` 响应映射：成功保存 `refundId`，失败保存 `errCode`、`errCodeDes`；同时让上层记录本地退款单号与微信退款单号。
3. 在 `PayRecord` 中或关联上下文中保留下单渠道类型，支付回调、主动查单、退款回调用同一渠道配置选择 `mpPayService` 或 `wxPayService`。
4. 微信支付回调解析后校验 `out_trade_no`、金额、appid、mch_id、payModel、payState，再更新本地支付状态。
5. 退款前先落 pending `RefundRecord`，并用 `out_refund_no/refund_trade_no` 精确匹配退款回调，不再只按 `pay_record_id LIMIT 1`。
6. 统一支付成功、取消、退款、超时关闭的幂等判断，让服务层判断与 SQL `WHERE` 条件表达同一套状态机。
7. 将支付成功落库与 HIS 同步拆开，HIS 同步使用独立幂等键、可重试任务和失败补偿。
8. 对源码中出现的 `weixin.pay.mchkey` 进行密钥治理：迁移到环境变量/密钥管理系统，评估仓库访问范围并按需轮换密钥。
9. 核实 `weixin.pay.callbackDomain` 的 HTTPS、公网可达性和反向代理配置。

## 建议补充验证

- 小程序支付成功回调：重复通知、本地订单号不匹配、金额不匹配。
- 公众号/H5 支付成功回调：确认用 `mpPayService` 创建的订单能否被当前 `wxPayService` 解析和主动查单。
- 微信主动查单：分别覆盖小程序订单与公众号订单。
- 微信退款成功：确认成功响应中是否能保存微信 `refundId`。
- 微信退款回调早到：渠道回调早于本地事务提交时，本地是否能最终收敛。
- 多次退款/退款重试：确认不会更新错退款记录。
- 状态迁移：`INIT -> SUCCESS`、`INIT -> CANCEL`、`SUCCESS -> REFUND`、超时关闭与退款状态不会复用同一数值。

## 审查文件索引

- `hospital-app/src/main/java/com/xinhis/hospital/config/weixin/WeixinConfiguration.java`
- `hospital-app/src/main/java/com/xinhis/hospital/config/security/WebSecurityConfig.java`
- `hospital-app/src/main/java/com/xinhis/hospital/controller/PayRecordController.java`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/RegisterRecordService.java`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/OutpatientRecordService.java`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/InpatientRecordService.java`
- `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/TestCovid19Service.java`
- `hospital-app/src/main/java/com/xinhis/hospital/task/CloseTimeOutPayRecordTask.java`
- `hospital-common/src/main/java/com/xinhis/hospital/enums/PayStatusEnum.java`
- `hospital-common/src/main/java/com/xinhis/hospital/enums/PayModelEnum.java`
- `hospital-common/src/main/java/com/xinhis/hospital/model/PayRecord.java`
- `hospital-common/src/main/java/com/xinhis/hospital/model/RefundRecord.java`
- `hospital-common/src/main/resources/mapping/PayRecordMapper.xml`
- `hospital-common/src/main/resources/mapping/RefundRecordMapper.xml`
