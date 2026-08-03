# AGENTS.md

## Module Role

- `hospital-app` is the runnable public/app service for patient-facing flows.
- Entry point: `src/main/java/com/xinhis/hospital/HospitalAppApplication.java`.
- It enables scheduling, Feign clients, and MyBatis-Plus pagination.
- This module owns public auth flows, payment callbacks, HIS ingress callbacks, WeChat/Alipay integration, scheduled sync, and image access rules.

## Security And Public Routes

- Main config: `src/main/java/com/xinhis/hospital/config/security/WebSecurityConfig.java`.
- Spring Security login/logout endpoints are `/api/user/sign_in` and `/api/user/sign_out`.
- JWT authentication is restored from the `Authorization` header by `config/security/JwtAuthenticationTokenFilter.java`.
- Some routes are intentionally ignored/allowed for payment callbacks, HIS callbacks, public queries, docs, and home flows. Do not assume controller routes are protected by Spring Security.
- `/image/**` has extra access control through `interceptor/ImageTokenValidationInterceptor.java` and `config/ImageTokenValidationConfig.java`.

## Payment Handling

- Read `docs/PAYMENT_LOGIC_REVIEW.md` and `docs/WECHAT_PAY_LOGIC_REVIEW.md` before payment work; do not duplicate those findings here.
- Callback and query controller: `controller/PayRecordController.java`.
- Core orchestration: `service/weapp/PayRecordService.java`.
- HIS sync handoff: `service/weapp/HisSyncService.java`.
- Public payment endpoints include WeChat payment callback, WeChat refund callback, Alipay callback, and payment cancel. They must validate business identity, provider identity, order, amount, status, and callback ordering themselves.
- Payment callback payloads carry internal identifiers in provider-specific fields; changes must preserve idempotency and local/HIS state consistency.
- Before changing `pay_state`, compare `hospital-common` `PayStatusEnum` with `PayRecordMapper.xml` writes.
- Refund changes must verify refund-record matching, callback sequencing, and HIS cancel sync behavior.

## HIS And Messaging

- Inbound HIS callback/controller logic is in `controller/HisRemoteController.java` and uses internal-IP checks before processing.
- App-side code should call HIS through `hospital-his` wrapper services, not raw Feign clients.
- Registration, outpatient, inpatient, and payment flows are tightly coupled to HIS state and WeChat template messaging.
- Avoid logging full patient identity, card, or payment details in HIS/payment paths.

## Scheduled Jobs

- `task/SyncHisStatusTask.java` runs every 5 minutes for payment/HIS status and canceled-registration sync.
- `task/ReleaseLockedRegisterSourceTask.java` runs every 5 minutes to release timed-out registration sources.
- `task/CloseTimeOutPayRecordTask.java` is a task component hook for timeout payment handling.
- Running the app against shared data can mutate payment, registration, and HIS sync state through scheduled jobs.

## Profiles And Responses

- `src/main/resources/application.yml` currently defaults to `dev`, not `app`.
- `application-dev.yml` and `application-app.yml` differ in callback domains, endpoints, and deployment assumptions; verify active profile before debugging payment/HIS behavior.
- Profile files include DB, Redis, HIS, WeChat, Alipay, cert, upload, and other external-service settings. Do not copy values into docs/logs.
- Many controllers return `config/servlet/ResponseHelper` or `AjaxResult`.
- `config/servlet/ResultControllerAdvice.java` rewrites image/resource URLs; check it before changing response fields that carry paths.

## Tests

- App tests are integration-sensitive and may touch real DB/Redis/HIS/payment paths.
- `service/weapp/PayRecordServiceTest.java` is a caveat example, not a safe isolated unit test.
- Payment, HIS, and scheduled-task changes need focused manual or integration verification when external services are available.
