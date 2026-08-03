# Pay Record Daily Backup Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add a safe daily job that copies previous-day `t_pay_record` rows into an append-only database backup table.

**Architecture:** The backup uses one fixed `t_pay_record_backup` table with metadata columns and a unique key on `(backup_date, source_pay_record_id)`. `hospital-common` owns one mapper method and XML `INSERT IGNORE ... SELECT`; `hospital-app` owns a small backup service and a scheduled task. The feature only reads `t_pay_record` and writes `t_pay_record_backup`, leaving payment, refund, callback, and HIS sync flows untouched.

**Tech Stack:** Java 8, Spring Boot 2.5.0, Maven multi-module, MyBatis/MyBatis-Plus XML mapper, MySQL, JUnit 4, Mockito.

---

## File Map

- Create: `sql/20260609_create_pay_record_backup.sql` - DDL for the append-only backup table.
- Modify: `hospital-common/src/main/java/com/xinhis/hospital/mapper/PayRecordMapper.java` - add the backup mapper method signature.
- Modify: `hospital-common/src/main/resources/mapping/PayRecordMapper.xml` - add the matching `INSERT IGNORE ... SELECT` statement.
- Create: `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordBackupService.java` - compute the previous `Asia/Shanghai` day window and call the mapper.
- Create: `hospital-app/src/main/java/com/xinhis/hospital/task/PayRecordBackupTask.java` - schedule the daily backup run.
- Create: `hospital-app/src/test/java/com/xinhis/hospital/service/weapp/PayRecordBackupServiceTest.java` - isolated unit test for date-window calculation and mapper invocation.
- Create: `hospital-app/src/test/java/com/xinhis/hospital/task/PayRecordBackupTaskTest.java` - isolated unit test for scheduled task delegation and failure logging behavior.

## Current Source Columns

Use the actual `PayRecord` model and `PayRecordMapper.xml` `BaseResultMap` as the source of truth. Do not use `Base_Column_List`; it omits `fee_sumamt`, `psn_acct_pay`, `fund_pay`, `deposit`, and `comm_medical_amt`. `PayRecord.java` also contains `sync_status`, but the current `BaseResultMap` does not map it; include `sync_status` in the backup because existing queries and updates reference `a.sync_status`.

Source columns to copy explicitly:

```text
id
user_id
patient_id
order_id
out_trade_no
pay_title
pay_amount
fee_sumamt
psn_acct_pay
fund_pay
deposit
comm_medical_amt
pay_time
pay_state
pay_type
pay_model
agt_ord_num
time_end
sync_status
create_by
create_time
update_by
update_time
```

## Task 1: Add Backup Table Migration

**Files:**
- Create: `sql/20260609_create_pay_record_backup.sql`

- [ ] **Step 1: Create the migration file**

Create `sql/20260609_create_pay_record_backup.sql` with this content:

```sql
CREATE TABLE IF NOT EXISTS `t_pay_record_backup` (
  `backup_id` bigint NOT NULL AUTO_INCREMENT COMMENT '备份记录ID',
  `source_pay_record_id` int NOT NULL COMMENT '原支付记录ID',
  `backup_date` date NOT NULL COMMENT '备份业务日期',
  `backup_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '备份写入时间',
  `user_id` int DEFAULT NULL COMMENT '用户ID',
  `patient_id` int DEFAULT NULL COMMENT '患者ID',
  `order_id` varchar(64) DEFAULT NULL COMMENT '订单号',
  `out_trade_no` varchar(64) DEFAULT NULL COMMENT '外部交易号',
  `pay_title` varchar(255) DEFAULT NULL COMMENT '支付标题',
  `pay_amount` decimal(10,2) DEFAULT NULL COMMENT '支付总金额',
  `fee_sumamt` decimal(10,2) DEFAULT NULL COMMENT '费用总额',
  `psn_acct_pay` decimal(10,2) DEFAULT NULL COMMENT '个人账户支付金额',
  `fund_pay` decimal(10,2) DEFAULT NULL COMMENT '基金支付金额',
  `deposit` decimal(10,2) DEFAULT NULL COMMENT '预存金额',
  `comm_medical_amt` varchar(64) DEFAULT NULL COMMENT 'HIS/医疗业务金额字段',
  `pay_time` datetime DEFAULT NULL COMMENT '支付时间',
  `pay_state` tinyint DEFAULT NULL COMMENT '支付状态',
  `pay_type` tinyint DEFAULT NULL COMMENT '支付类型',
  `pay_model` tinyint DEFAULT NULL COMMENT '支付模式',
  `agt_ord_num` varchar(64) DEFAULT NULL COMMENT '代理订单号',
  `time_end` datetime DEFAULT NULL COMMENT '支付完成时间',
  `sync_status` tinyint DEFAULT NULL COMMENT '同步状态',
  `create_by` varchar(64) DEFAULT NULL COMMENT '创建人',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT NULL COMMENT '更新人',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`backup_id`),
  UNIQUE KEY `uk_pay_record_backup_date_source` (`backup_date`, `source_pay_record_id`),
  KEY `idx_pay_record_backup_date` (`backup_date`),
  KEY `idx_pay_record_backup_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='支付记录每日备份表';
```

- [ ] **Step 2: Verify the migration is syntactically self-contained**

Run:

```bash
rg -n "CREATE TABLE IF NOT EXISTS `t_pay_record_backup`|uk_pay_record_backup_date_source|source_pay_record_id" sql/20260609_create_pay_record_backup.sql
```

Expected: output includes the table name, unique key, and `source_pay_record_id` column.

- [ ] **Step 3: Commit if requested**

Do not commit unless the user explicitly asks. If committing is requested, run:

```bash
git add sql/20260609_create_pay_record_backup.sql
git commit -m "db: add pay record backup table"
```

## Task 2: Write the Backup Service Test

**Files:**
- Create: `hospital-app/src/test/java/com/xinhis/hospital/service/weapp/PayRecordBackupServiceTest.java`

- [ ] **Step 1: Create the failing service test**

Create `hospital-app/src/test/java/com/xinhis/hospital/service/weapp/PayRecordBackupServiceTest.java` with this content:

```java
package com.hospital.server.service.weapp;

import com.hospital.server.mapper.PayRecordMapper;
import org.junit.Test;

import java.time.Clock;
import java.time.Instant;
import java.time.ZoneId;
import java.util.Date;

import static org.junit.Assert.assertEquals;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

public class PayRecordBackupServiceTest {

    @Test
    public void backupPreviousDayUsesShanghaiDayWindow() {
        PayRecordMapper mapper = mock(PayRecordMapper.class);
        ZoneId zone = ZoneId.of("Asia/Shanghai");
        Clock clock = Clock.fixed(Instant.parse("2026-06-09T03:15:00Z"), zone);
        PayRecordBackupService service = new PayRecordBackupService(mapper, clock);

        Date start = Date.from(Instant.parse("2026-06-07T16:00:00Z"));
        Date end = Date.from(Instant.parse("2026-06-08T16:00:00Z"));
        java.sql.Date backupDate = java.sql.Date.valueOf("2026-06-08");

        when(mapper.backupPayRecordsByCreateTimeRange(eq(start), eq(end), eq(backupDate))).thenReturn(7);

        int count = service.backupPreviousDay();

        assertEquals(7, count);
        verify(mapper).backupPayRecordsByCreateTimeRange(eq(start), eq(end), eq(backupDate));
    }
}
```

- [ ] **Step 2: Run the service test and verify it fails**

Run:

```bash
mvn -pl hospital-app -am test -DskipTests=false -Dtest=PayRecordBackupServiceTest
```

Expected: FAIL because `PayRecordBackupService` and `backupPayRecordsByCreateTimeRange` do not exist yet.

## Task 3: Add the Mapper Method

**Files:**
- Modify: `hospital-common/src/main/java/com/xinhis/hospital/mapper/PayRecordMapper.java`

- [ ] **Step 1: Add the method signature**

Modify `PayRecordMapper.java`. The file already imports `org.apache.ibatis.annotations.Param` and `java.util.Date`, so add this method before the closing `}`:

```java
    /**
     * 备份指定创建时间范围内的支付记录。
     */
    int backupPayRecordsByCreateTimeRange(@Param("startTime") Date startTime,
                                          @Param("endTime") Date endTime,
                                          @Param("backupDate") java.sql.Date backupDate);
```

- [ ] **Step 2: Check the signature exists once**

Run:

```bash
rg -n "backupPayRecordsByCreateTimeRange" hospital-common/src/main/java/com/xinhis/hospital/mapper/PayRecordMapper.java
```

Expected: one method declaration with three `@Param` arguments.

## Task 4: Add the Mapper XML Statement

**Files:**
- Modify: `hospital-common/src/main/resources/mapping/PayRecordMapper.xml`

- [ ] **Step 1: Add the matching insert statement**

Add this XML statement near the other mapper statements in `PayRecordMapper.xml`, before `</mapper>`:

```xml
    <insert id="backupPayRecordsByCreateTimeRange">
        INSERT IGNORE INTO t_pay_record_backup (
            source_pay_record_id,
            backup_date,
            backup_time,
            user_id,
            patient_id,
            order_id,
            out_trade_no,
            pay_title,
            pay_amount,
            fee_sumamt,
            psn_acct_pay,
            fund_pay,
            deposit,
            comm_medical_amt,
            pay_time,
            pay_state,
            pay_type,
            pay_model,
            agt_ord_num,
            time_end,
            sync_status,
            create_by,
            create_time,
            update_by,
            update_time
        )
        SELECT
            id,
            #{backupDate,jdbcType=DATE},
            NOW(),
            user_id,
            patient_id,
            order_id,
            out_trade_no,
            pay_title,
            pay_amount,
            fee_sumamt,
            psn_acct_pay,
            fund_pay,
            deposit,
            comm_medical_amt,
            pay_time,
            pay_state,
            pay_type,
            pay_model,
            agt_ord_num,
            time_end,
            sync_status,
            create_by,
            create_time,
            update_by,
            update_time
        FROM t_pay_record
        WHERE create_time &gt;= #{startTime,jdbcType=TIMESTAMP}
          AND create_time &lt; #{endTime,jdbcType=TIMESTAMP}
    </insert>
```

- [ ] **Step 2: Verify mapper/XML lockstep**

Run:

```bash
rg -n "backupPayRecordsByCreateTimeRange" hospital-common/src/main/java/com/xinhis/hospital/mapper/PayRecordMapper.java hospital-common/src/main/resources/mapping/PayRecordMapper.xml
```

Expected: one Java method declaration and one XML statement id with the exact same name.

## Task 5: Implement the Backup Service

**Files:**
- Create: `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordBackupService.java`
- Test: `hospital-app/src/test/java/com/xinhis/hospital/service/weapp/PayRecordBackupServiceTest.java`

- [ ] **Step 1: Create the service implementation**

Create `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordBackupService.java` with this content:

```java
package com.hospital.server.service.weapp;

import com.hospital.server.mapper.PayRecordMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.time.Clock;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Date;

@Slf4j
@Service
public class PayRecordBackupService {

    private static final ZoneId SHANGHAI_ZONE = ZoneId.of("Asia/Shanghai");

    private final PayRecordMapper payRecordMapper;
    private final Clock clock;

    public PayRecordBackupService(PayRecordMapper payRecordMapper) {
        this(payRecordMapper, Clock.system(SHANGHAI_ZONE));
    }

    PayRecordBackupService(PayRecordMapper payRecordMapper, Clock clock) {
        this.payRecordMapper = payRecordMapper;
        this.clock = clock;
    }

    public int backupPreviousDay() {
        LocalDate currentDate = LocalDate.now(clock.withZone(SHANGHAI_ZONE));
        LocalDate backupDate = currentDate.minusDays(1);

        Date startTime = Date.from(backupDate.atStartOfDay(SHANGHAI_ZONE).toInstant());
        Date endTime = Date.from(currentDate.atStartOfDay(SHANGHAI_ZONE).toInstant());
        java.sql.Date sqlBackupDate = java.sql.Date.valueOf(backupDate);

        int count = payRecordMapper.backupPayRecordsByCreateTimeRange(startTime, endTime, sqlBackupDate);
        log.info("支付记录备份完成，backupDate={}，insertedRows={}", backupDate, count);
        return count;
    }
}
```

- [ ] **Step 2: Run the service test and verify it passes**

Run:

```bash
mvn -pl hospital-app -am test -DskipTests=false -Dtest=PayRecordBackupServiceTest
```

Expected: PASS.

## Task 6: Write the Scheduled Task Test

**Files:**
- Create: `hospital-app/src/test/java/com/xinhis/hospital/task/PayRecordBackupTaskTest.java`

- [ ] **Step 1: Create the failing scheduled task test**

Create `hospital-app/src/test/java/com/xinhis/hospital/task/PayRecordBackupTaskTest.java` with this content:

```java
package com.hospital.server.task;

import com.hospital.server.service.weapp.PayRecordBackupService;
import org.junit.Test;

import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

public class PayRecordBackupTaskTest {

    @Test
    public void backupPayRecordsDelegatesToService() {
        PayRecordBackupService service = mock(PayRecordBackupService.class);
        PayRecordBackupTask task = new PayRecordBackupTask(service);

        when(service.backupPreviousDay()).thenReturn(3);

        task.backupPayRecords();

        verify(service).backupPreviousDay();
    }

    @Test
    public void backupPayRecordsLogsAndContinuesAfterServiceFailure() {
        PayRecordBackupService service = mock(PayRecordBackupService.class);
        PayRecordBackupTask task = new PayRecordBackupTask(service);

        when(service.backupPreviousDay()).thenThrow(new RuntimeException("backup failed"));

        task.backupPayRecords();

        verify(service).backupPreviousDay();
    }
}
```

- [ ] **Step 2: Run the scheduled task test and verify it fails**

Run:

```bash
mvn -pl hospital-app -am test -DskipTests=false -Dtest=PayRecordBackupTaskTest
```

Expected: FAIL because `PayRecordBackupTask` does not exist yet.

## Task 7: Implement the Scheduled Task

**Files:**
- Create: `hospital-app/src/main/java/com/xinhis/hospital/task/PayRecordBackupTask.java`
- Test: `hospital-app/src/test/java/com/xinhis/hospital/task/PayRecordBackupTaskTest.java`

- [ ] **Step 1: Create the scheduled task implementation**

Create `hospital-app/src/main/java/com/xinhis/hospital/task/PayRecordBackupTask.java` with this content:

```java
package com.hospital.server.task;

import com.hospital.server.service.weapp.PayRecordBackupService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
public class PayRecordBackupTask {

    private static final Logger log = LoggerFactory.getLogger(PayRecordBackupTask.class);

    private final PayRecordBackupService payRecordBackupService;

    public PayRecordBackupTask(PayRecordBackupService payRecordBackupService) {
        this.payRecordBackupService = payRecordBackupService;
    }

    @Scheduled(cron = "0 30 2 * * ?", zone = "Asia/Shanghai")
    public void backupPayRecords() {
        log.info("开始执行支付记录每日备份定时任务");
        try {
            int count = payRecordBackupService.backupPreviousDay();
            log.info("支付记录每日备份定时任务执行成功，本次新增备份记录数量：{}", count);
        } catch (Exception ex) {
            log.error("支付记录每日备份定时任务执行异常", ex);
        }
        log.info("结束执行支付记录每日备份定时任务");
    }
}
```

- [ ] **Step 2: Run the scheduled task test and verify it passes**

Run:

```bash
mvn -pl hospital-app -am test -DskipTests=false -Dtest=PayRecordBackupTaskTest
```

Expected: PASS.

## Task 8: Compile and Focused Verification

**Files:**
- Verify: `hospital-common/src/main/java/com/xinhis/hospital/mapper/PayRecordMapper.java`
- Verify: `hospital-common/src/main/resources/mapping/PayRecordMapper.xml`
- Verify: `hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordBackupService.java`
- Verify: `hospital-app/src/main/java/com/xinhis/hospital/task/PayRecordBackupTask.java`
- Verify: `hospital-app/src/test/java/com/xinhis/hospital/service/weapp/PayRecordBackupServiceTest.java`
- Verify: `hospital-app/src/test/java/com/xinhis/hospital/task/PayRecordBackupTaskTest.java`

- [ ] **Step 1: Run the focused service test**

Run:

```bash
mvn -pl hospital-app -am test -DskipTests=false -Dtest=PayRecordBackupServiceTest
```

Expected: PASS.

- [ ] **Step 2: Run the focused scheduled task test**

Run:

```bash
mvn -pl hospital-app -am test -DskipTests=false -Dtest=PayRecordBackupTaskTest
```

Expected: PASS.

- [ ] **Step 3: Run compile**

Run from repository root:

```bash
mvn -q -DskipTests compile
```

Expected: exit code 0. If it fails because of pre-existing unrelated repository issues, capture the exact failure and do not hide it.

- [ ] **Step 4: Inspect mapper columns before final claim**

Run:

```bash
rg -n "fee_sumamt|psn_acct_pay|fund_pay|deposit|comm_medical_amt|sync_status|INSERT IGNORE INTO t_pay_record_backup" hospital-common/src/main/resources/mapping/PayRecordMapper.xml
```

Expected: the backup insert includes all listed columns.

## Task 9: Optional Local Database Idempotency Check

**Files:**
- No production code changes.

- [ ] **Step 1: Only run this with a safe local MySQL database**

Do not run this against shared or production-like data. Confirm the active profile points to a safe local database before executing SQL.

- [ ] **Step 2: Apply the migration locally**

Run the contents of `sql/20260609_create_pay_record_backup.sql` against the safe local `hospital` database.

Expected: `t_pay_record_backup` exists with unique key `uk_pay_record_backup_date_source`.

- [ ] **Step 3: Verify rerun idempotency manually**

Call `backupPayRecordsByCreateTimeRange` twice for a window containing at least one local fixture row.

Expected: the first call inserts rows; the second call inserts no duplicates for the same `backup_date` because `INSERT IGNORE` and the unique key suppress duplicate backup rows.

## Task 10: Final Review and Commit Strategy

**Files:**
- Review all created and modified files from Tasks 1-8.

- [ ] **Step 1: Confirm no payment/HIS flow files changed**

Run:

```bash
git diff --name-only
```

Expected: changed files are limited to the migration, mapper method/XML, backup service, backup task, and focused tests. `PayRecordService.java`, `HisSyncService.java`, payment controllers, refund logic, and callback code are not changed.

- [ ] **Step 2: Review the diff**

Run:

```bash
git diff -- sql/20260609_create_pay_record_backup.sql hospital-common/src/main/java/com/xinhis/hospital/mapper/PayRecordMapper.java hospital-common/src/main/resources/mapping/PayRecordMapper.xml hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordBackupService.java hospital-app/src/main/java/com/xinhis/hospital/task/PayRecordBackupTask.java hospital-app/src/test/java/com/xinhis/hospital/service/weapp/PayRecordBackupServiceTest.java hospital-app/src/test/java/com/xinhis/hospital/task/PayRecordBackupTaskTest.java
```

Expected: source payment table is only selected from; no SQL updates `t_pay_record`; logs include backup date/count only, not full payment objects or sensitive identifiers.

- [ ] **Step 3: Commit only if requested**

Do not commit unless the user explicitly asks. If committing is requested, prefer one commit for the complete backup feature:

```bash
git add sql/20260609_create_pay_record_backup.sql hospital-common/src/main/java/com/xinhis/hospital/mapper/PayRecordMapper.java hospital-common/src/main/resources/mapping/PayRecordMapper.xml hospital-app/src/main/java/com/xinhis/hospital/service/weapp/PayRecordBackupService.java hospital-app/src/main/java/com/xinhis/hospital/task/PayRecordBackupTask.java hospital-app/src/test/java/com/xinhis/hospital/service/weapp/PayRecordBackupServiceTest.java hospital-app/src/test/java/com/xinhis/hospital/task/PayRecordBackupTaskTest.java
git commit -m "feat: add daily pay record backup"
```

## Self-Review

- Spec coverage: Tasks 1, 3, and 4 create the database backup destination and idempotent `INSERT IGNORE ... SELECT`; Tasks 5 and 7 implement previous-day `Asia/Shanghai` scheduling; Task 8 verifies compile and mapper columns.
- Safety coverage: No task modifies payment status, refund branches, callback routes, HIS sync status, `PayRecordService`, or `HisSyncService`.
- Placeholder scan: The plan contains no placeholder markers, deferred implementation, or unspecified test instructions. The optional database check is explicitly gated on a safe local MySQL database.
- Type consistency: The mapper method uses `Date`, `Date`, and `java.sql.Date`; XML parameter names match `startTime`, `endTime`, and `backupDate`; tests verify the same method signature.
- Known schema risk: The DDL column lengths and decimal precision are based on existing Java/XML metadata, not a live `SHOW CREATE TABLE t_pay_record`. If a live database schema is available, compare this DDL against it before applying migration in a shared environment.

## Execution Handoff

Plan complete and saved to `docs/superpowers/plans/2026-06-09-pay-record-daily-backup-implementation.md`. Two execution options:

1. Subagent-Driven (recommended) - dispatch a fresh subagent per task, review between tasks, fast iteration.
2. Inline Execution - execute tasks in this session using executing-plans, batch execution with checkpoints.

Which approach?
