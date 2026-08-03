# AGENTS.md

## Module Role

- `hospital-admin` is the runnable admin/back-office service.
- Entry point: `src/main/java/com/hospital/server/HospitalAdminApplication.java`.
- It enables scheduling, Feign clients, transaction management, AOP proxy exposure, and MyBatis-Plus pagination/meta handling.
- Default runtime profile is selected from `src/main/resources/application.yml` as `admin`.

## Routes And Permissions

- Business controllers usually live under `src/main/java/com/hospital/server/controller` with `/t/...` routes and `@PreAuthorize("@ss.hasPermi(...)")` checks.
- System routes use `/system/...` permission naming conventions.
- `SysLoginController` is special: login, user-info, and router endpoints are top-level relative routes rather than `/t/...` business routes.
- `ScheduleController` is the representative complex controller for `/t/schedule` operations: save, batch-save, revoke, copy, stop, replace, and HIS doctor-plan sync.

## Security And Tokens

- Security is stateless JWT-based, not session-based.
- Main config: `src/main/java/com/hospital/server/config/SecurityConfig.java`.
- JWT authentication is populated by `filter/JwtAuthenticationTokenFilter.java` into `SecurityContextHolder`.
- Token settings bind through `config/properties/TokenProperties.java`; do not copy configured secrets or expiry values into docs/logs.
- `interceptor/TokenInterceptor.java` exists but is not the active auth path and returns `false` from `preHandle`; do not wire it in casually.
- Public route changes belong in `SecurityConfig` and need explicit review against controller-level validation.

## Scheduling

- Scheduling is enabled globally by the application class.
- `task/SyncHisDoctorPlan.java` runs daily at 23:00 Asia/Shanghai and calls `scheduleService.syncHisDoctorPlan()`.
- Manual schedule sync in `ScheduleController` checks Redis to avoid concurrent syncs.
- Schedule-related edits should account for HIS side effects and quota/detail consistency.

## Mapper Scan

- Admin scans `com.hospital.server` broadly for mappers.
- App scans only `com.hospital.server.mapper`.
- Placing mapper interfaces outside the common mapper package can affect admin differently from app.

## Profiles And Tests

- `src/main/resources/application-admin.yml` carries admin port, context path, datasource, Redis, HIS, token, and upload settings. Do not quote environment values.
- `pom.xml` sets admin packaging details and also skips tests by default; use explicit `-DskipTests=false` when intending to run tests.
- Tests are mixed: Mockito-style controller tests exist, while `@SpringBootTest` tests may need DB/Redis/HIS availability.
- For schedule work, verify both controller behavior and service-side batch/detail generation where possible.
