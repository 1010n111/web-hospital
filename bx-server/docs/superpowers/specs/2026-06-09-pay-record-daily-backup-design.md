# Daily Pay Record Database Backup Design

Date: 2026-06-09
Status: Approved for implementation planning

## Objective

Create a daily database-table backup for records in `t_pay_record` without changing any payment, refund, callback, or HIS synchronization behavior.

The backup is for data retention and operational recovery visibility. It must be safe to rerun for the same day and must not mutate the source payment table.

## Approved Design

Use one append-only backup table, tentatively named `t_pay_record_backup`.

Each scheduled run backs up payment records created during the previous calendar day in `Asia/Shanghai` time. The source selection window is:

- `create_time >= startOfPreviousDay`
- `create_time < startOfCurrentDay`

The scheduled task should run in `hospital-app`, because payment records and payment/HIS tasks already live there and `HospitalAppApplication` has scheduling enabled.

## Backup Table Shape

The backup table should store backup metadata plus a copy of the source payment-record columns needed to reconstruct or inspect the backed-up row.

Required metadata columns:

- `backup_id`: backup table primary key.
- `source_pay_record_id`: original `t_pay_record.id` value.
- `backup_date`: logical date being backed up.
- `backup_time`: timestamp when the backup row was inserted.

The table must include a unique key on `(backup_date, source_pay_record_id)` so rerunning the backup for the same day is idempotent.

The source payment fields should mirror `PayRecord` / `PayRecordMapper.xml` rather than introducing a second payment model. Implementation should verify the exact source column list against the existing result map before writing SQL.

## Scheduling

Add a new scheduled task under:

`hospital-app/src/main/java/com/hospital/server/task`

Use the existing task style:

- `@Component`
- Lombok `@Slf4j`
- `@Scheduled(cron = ..., zone = "Asia/Shanghai")`
- start/end logs
- `try/catch` around the task body
- log row counts, not full payment-record objects

The cron can follow the existing daily-task pattern used by `SyncHisDoctorPlan`, adjusted for a low-traffic backup window. The implementation plan should choose the exact run time explicitly.

## Data Access

Use the existing shared mapper layer in `hospital-common`.

Expected implementation shape:

- Add one mapper method to `PayRecordMapper.java` for backing up a date range.
- Add the corresponding XML statement in `PayRecordMapper.xml`.
- Prefer `INSERT ... SELECT` from `t_pay_record` into `t_pay_record_backup` for consistency and efficiency.
- Use the unique key to avoid duplicate rows on rerun.

Because mapper interfaces and XML are coupled in this project, the method signature and XML statement id must match exactly.

## Safety Rules

The backup feature must not modify:

- `t_pay_record`
- payment status values
- refund branches
- callback routes
- HIS synchronization status
- `PayRecordService`
- `HisSyncService`

It should only read `t_pay_record` and write `t_pay_record_backup`.

Logs must not print complete `PayRecord` objects or full sensitive business identifiers. Log only the logical backup date and inserted row count.

## Failure Behavior

If the scheduled backup fails, it should log the exception and allow the application to continue running. A later rerun for the same logical `backup_date` should be safe because of `(backup_date, source_pay_record_id)` idempotency.

No retry loop is required in the first implementation. Manual rerun support can be added later only if requested.

## Validation Expectations

Implementation should verify:

1. Mapper interface and XML statement ids match.
2. The backup SQL includes all intended source columns.
3. The unique key prevents duplicate backup rows for the same source record and backup date.
4. The scheduled task computes the previous-day window correctly for `Asia/Shanghai`.
5. `mvn -q -DskipTests compile` succeeds, or any unrelated pre-existing compile failures are documented.

## Out Of Scope

- Exporting backups to files.
- Creating one backup table per day.
- Deleting or archiving old backup rows.
- Changing payment, refund, callback, or HIS synchronization logic.
- Adding a user-facing admin page for backup status.
