# AGENTS.md

## Project Shape

- Maven multi-module Spring Boot 2.5.0 project targeting Java 8; root `pom.xml` modules are `hospital-common`, `hospital-admin`, `hospital-app`, and `hospital-his`.
- Runnable services are `hospital-admin/src/main/java/com/xinhis/hospital/HospitalAdminApplication.java` and `hospital-app/src/main/java/com/xinhis/hospital/HospitalAppApplication.java`.
- `hospital-common` owns shared domain models, mapper interfaces, utilities, MyBatis/MyBatis-Plus config dependencies, Redis helpers, and XML mappers in `hospital-common/src/main/resources/mapping/*Mapper.xml`.
- `hospital-his` owns HIS Feign clients and request/response DTO/VO contracts; Feign URLs come from `his.url` except special-case clients documented in the module.
- Module-specific guidance exists in child `AGENTS.md` files. Read the nearest child file before editing under a module.

## Commands

- There is no Maven wrapper. Maven was available in this session as `Apache Maven 3.9.16` with Java `1.8.0_491`; verify local Maven before relying on commands.
- Build/compile: `mvn -q -DskipTests compile`.
- Package one service with dependencies: `mvn -pl hospital-admin -am package` or `mvn -pl hospital-app -am package`.
- Run locally: `mvn -pl hospital-admin -am spring-boot:run` or `mvn -pl hospital-app -am spring-boot:run`.
- Focused tests need surefire skip overrides: `mvn -pl hospital-admin -am test -DskipTests=false -Dtest=DoctorServiceTest` or `mvn -pl hospital-app -am test -DskipTests=false -Dtest=PayRecordServiceTest`.

## Runtime And Profiles

- `hospital-admin/src/main/resources/application.yml` defaults to the `admin` profile.
- `hospital-app/src/main/resources/application.yml` currently defaults to `dev`; `application-app.yml` is a separate deployment profile. Verify the active profile before assuming callback domains, ports, or external service URLs.
- Override profiles with `-Dspring-boot.run.profiles=<profile>` for `spring-boot:run` or `-Dspring.profiles.active=<profile>` for packaged jars.
- Profile files contain environment-specific DB, Redis, HIS, upload path, cert path, WeChat, Alipay, and other service settings. Do not copy credential values into docs, logs, commits, or prompts.
- Local runs/tests expect a `hospital` MySQL database, Redis, and often reachable HIS/payment-related services depending on the code path.
- Both runnable services enable scheduling; account for scheduled jobs when running against shared data.

## Persistence And Tests

- Mapper XML is loaded from `classpath:mapping/*Mapper.xml`; when changing mapper interfaces or models, update XML under `hospital-common/src/main/resources/mapping` in the same change.
- Admin mapper scan is broad (`com.xinhis.hospital`); app mapper scan is narrower (`com.xinhis.hospital.mapper`). Package placement can affect services differently.
- Existing tests under `hospital-admin/src/test` and `hospital-app/src/test` are a mix of Mockito-style unit tests and Spring context/integration tests. Integration tests may call real DB/Redis/HIS/payment flows.
- Root surefire config skips tests by default, and `hospital-admin` also sets `skipTests`; do not assume `package` ran tests.
- `hospital-common` has no module-local `src/test` directory; validate shared mapper/model/config changes through consuming modules.

## Payment And HIS Risk Areas

- For payment-related work, first review `docs/PAYMENT_LOGIC_REVIEW.md` and `docs/WECHAT_PAY_LOGIC_REVIEW.md`; keep `AGENTS.md` guidance short and link to those docs instead of duplicating findings.
- Payment callbacks, refunds, cancel, and HIS sync are high-risk coordination paths in `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordService.java` and `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/HisSyncService.java`.
- Payment callback routes are intentionally public in app security config; each endpoint must validate its own business identity, order, amount, status, and provider context.
- `pay_state` semantics are fragile: check both `hospital-common/src/main/java/com/xinhis/hospital/enums/PayStatusEnum.java` and `hospital-common/src/main/resources/mapping/PayRecordMapper.xml` before changing payment state logic.
- HIS calls should go through `hospital-his/src/main/java/com/xinhis/hospital/feign/WrapperHisRemoteService.java`, which encodes remote success/error semantics.

## Hotspots

- Treat these as coordination points requiring focused tests or manual verification: `PayRecordService`, `OutpatientRecordService`, `RegisterRecordService`, `ScheduleService`, `WrapperHisRemoteService`, and `ExcelUtil`.
- Avoid casual edits to payment callbacks, refund branches, HIS response validation, schedule quota updates, mapper result maps, and shared Excel import/export conversion rules.

## Artifacts And Repo Hygiene

- Ignore generated/runtime output: `target/`, `logs/`, `.omo/`, `.sisyphus/`, and IDE files are not source.
- Do not commit production JAR binaries. `production-jars/20260510_132653/README.md` stores fingerprints only; keep binaries in deploy packages or an artifact repository.
- SQL migrations are kept under `sql/`; currently `20260511_add_doctor_select_display.sql` adds `t_doctor.select_display`.
- The root `README.md` is Gitee boilerplate, not a reliable source for setup or architecture.
