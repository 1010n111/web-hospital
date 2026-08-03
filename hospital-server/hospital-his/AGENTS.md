# AGENTS.md

## Module Role

- `hospital-his` is the HIS integration contract module.
- It owns Feign clients, wrapper services, external request DTOs, response VOs, and HIS configuration binding.
- Treat DTO/VO field names and endpoint paths as external contracts, not local refactor targets.

## Client And Wrapper Pattern

- `feign/HisRemoteService.java` declares the main remote HIS contract and should stay thin.
- Internal code should use `feign/WrapperHisRemoteService.java` as the HIS boundary.
- Wrapper methods log operation summaries, validate remote responses, normalize odd payload shapes, and translate failures to `HisRemoteException`.
- Put HIS response-shape adaptation in the wrapper, not in raw Feign interfaces or app/admin business services.

## Response Semantics

- HIS success is encoded as remote `code == 0` in wrapper checks.
- Shared `AjaxResult` elsewhere defaults to `code=200`; do not substitute normal local success semantics into HIS validation.
- Preserve wrapper exception translation. Do not leak raw Feign, parse, or null-response failures to callers unless intentionally changing the integration contract.
- Some HIS endpoints return strings or maps that the wrapper parses manually; keep those quirks localized.

## Config And Special Clients

- Main HIS base URL comes from `his.url` via `@FeignClient(url = "${his.url}")`.
- `config/HisConfig.java` binds `his.url` and `his.createUserID`; do not quote configured values in docs/logs.
- `feign/CloudFileRemoteService.java` is a special-case cloud-film client with a hard-coded external URL and raw string response contract. Do not standardize it into the main HIS client without confirming the integration.
- `feign/FeignConfiguration.java` intentionally keeps Feign logging at `BASIC`; avoid enabling body-level logs around patient/payment data.

## DTO And VO Contracts

- `dto` classes are external-contract request/transfer objects; keep names and field shapes aligned with HIS.
- `vo` classes are contract/data-only response and request envelope objects; avoid business behavior there.
- `vo/InputObject.java` is the common request envelope for many endpoints.
- `vo/ReqBaseTestVo.java` is a special test-related envelope with `db` plus raw `data`; do not treat it like the normal request shape.
- Several request VOs carry `createUserID`; this is part of HIS request construction, not incidental metadata.

## Privacy And Logging

- Package docs already warn not to fully log sensitive fields. Follow that rule for patient identity, card numbers, phone numbers, order/payment data, and raw HIS payloads.
- Wrapper logs should stay summary-oriented. If adding logs, prefer operation name and non-sensitive identifiers.

## Tests

- This module is primarily contract code; meaningful verification often requires app/admin call paths plus reachable HIS or mocked Feign responses.
- For wrapper changes, verify both success (`code == 0`) and failure/null/parse paths.
