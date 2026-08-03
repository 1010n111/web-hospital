# src/api KNOWLEDGE BASE

## OVERVIEW
Backend wrappers grouped by domain. All wrappers call the shared axios service in `src/utils/request.js`.

## STRUCTURE
```
src/api/
├── *.js                 # hospital business modules, mostly `/t/...`
├── system/              # RuoYi system CRUD modules
├── monitor/             # logs, cache, online users, server, jobs
└── tool/gen.js          # code-generation backend wrappers
```

## WHERE TO LOOK
| Task | Location | Notes |
|------|----------|-------|
| Hospital CRUD | `hospital.js`, `information.js`, `hospital-notice.js`, etc. | Usually `list`, `getById`, `save`, `update`, `deleteById`. |
| Scheduling | `schedule.js`, `schedule-config.js`, `schedule-stop.js`, `schedule-replace.js` | POST-heavy; many bodies are `qs.stringify(...)`. |
| Questionnaire | `questionnaire.js`, `questionnaire-answer.js` | `saveItems` posts `{ json: JSON.stringify(items) }` after builder conversion. |
| RuoYi system screens | `system/*.js` | REST-ish `/system/...` endpoints with `get/add/update/del/export` names. |
| Monitoring | `monitor/*.js` | Logs and jobs include export/clean/delete actions. |
| Login/menu | `login.js`, `menu.js` | Auth token and dynamic route bootstrap. |
| Upload | `file.js` | Multipart wrapper uses `Content-Type: multipart/form-data`. |

## CONVENTIONS
- Use named exports; no default exports in API modules.
- Import shared client as `request` from `@/utils/request`.
- GET list endpoints pass filters as `params: query`.
- Hospital `/t/*` POST endpoints generally pass `data: qs.stringify(data)` or `qs.stringify({ id })`.
- RuoYi `/system`, `/monitor`, `/tool` modules often pass raw `data` and use `put`/`delete` methods.
- Common hospital names are short: `list`, `save`, `update`, `deleteById`, `getById`; system names are domain-prefixed: `listUser`, `addRole`, `delPost`.

## ANTI-PATTERNS
- Do not switch a `qs.stringify` POST to JSON unless backend contract changed.
- Do not wrap responses in another layer; callers expect the shared service's normalized payload.
- Do not infer endpoint style from a different subtree: `/t/*` and `/system/*` use different verb/body conventions.
- Avoid adding side-effect logic in API modules; keep them thin request declarations.

## HOTSPOTS
- `src/api/schedule.js`: schedule lifecycle actions: plan, save, copy, revoke, stop, replace, batchAddNum, details.
- `src/api/questionnaire.js`: builder persistence including `getItems` and `saveItems`.
- `src/api/system/user.js`: broad user profile/import/avatar/password surface.
