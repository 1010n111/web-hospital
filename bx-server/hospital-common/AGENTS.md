# AGENTS.md

## Module Role

- `hospital-common` is the shared contract/infrastructure module for both runnable services.
- It owns domain models, mapper interfaces, XML mappers, shared Spring config, Redis/file helpers, enums, annotations, base response objects, and utilities.
- Changes here can affect both `hospital-admin` and `hospital-app` even when no service module file changes.

## Mapper And Model Coupling

- Mapper interfaces live in `src/main/java/com/xinhis/hospital/mapper`; XML lives in `src/main/resources/mapping`.
- Keep mapper method names and XML statement ids in lockstep. XML `namespace` must match the mapper interface FQCN.
- Models live in `src/main/java/com/xinhis/hospital/model` and commonly mix persistence columns with transient join/display fields.
- For join-only or computed model fields, use `@TableField(exist = false)` and map aliases explicitly in XML.
- Check both Java annotations and XML `resultMap` entries when adding, renaming, or removing a column.
- `DoctorMapper.xml` and `SysUserMapper.xml` are representative examples for join-heavy result maps and nested associations.

## Config And Utilities

- Shared config under `src/main/java/com/xinhis/hospital/config` is consumed by service modules; avoid service-specific assumptions here.
- `FileConfig` is static state backed by `@ConfigurationProperties(prefix = "file")`; edits affect upload paths, image serving, and file helpers globally.
- `ResourcesConfig` and `ImageInterceptorConfig` define shared `/image/**` behavior; preserve path matching and interceptor ordering unless intentionally changing image access.
- `RedisConfig` sets serialization rules used by `RedisCache` and cache-backed helpers such as `DictUtils`.
- Utilities under `src/main/java/com/xinhis/hospital/utils` are shared infrastructure. Avoid signature changes unless all call sites are updated.
- `ExcelUtil` is a high-risk shared utility: annotation semantics, reflection setters, type conversion, sheet splitting, and workbook lifecycle affect imports/exports across modules.

## Dependency Caveat

- `pom.xml` includes a `system`-scoped dependency on `lib/secure-ext-spring-boot-starter-2.0.0-RELEASE.jar`.
- Build, CI, packaging, and dependency-cleanup work must preserve or explicitly replace this local jar dependency.

## Query Safety

- Mapper XML contains legacy patterns including `SELECT *`, large joins, dynamic SQL, and alias-dependent result mapping.
- Treat `${...}` dynamic SQL as injection-sensitive. Prefer existing whitelist helpers such as `SqlUtil` when touching order-by or raw SQL fragments.
- Payment status SQL in `PayRecordMapper.xml` must be checked with `PayStatusEnum` before any payment-state change.
- Refund and schedule lock SQL are coupled to app payment and registration flows; verify caller behavior before editing mapper statements.

## Tests

- There is no module-local `src/test` tree.
- Compile alone does not prove mapper XML correctness against a real schema.
- Validate shared model/mapper/config edits through the consuming app/admin module and, where possible, a focused integration path that loads `classpath:mapping/*Mapper.xml`.
