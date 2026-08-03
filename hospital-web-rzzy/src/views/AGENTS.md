# src/views KNOWLEDGE BASE

## OVERVIEW
Element-UI pages organized by business domain and inherited RuoYi admin modules.

## STRUCTURE
```
src/views/
├── dashboard/           # charts and home panels
├── hospital/            # hospital info and notices
├── schedule/            # scheduling screens and form dialogs
├── questionnaire/       # questionnaire list, answers, custom builder
├── system/              # RuoYi config/dept/dict/menu/notice/post/role/user
├── monitor/             # admin/cache/druid/job/log/online/operlog
├── tool/                # form builder, code generator, swagger
└── *.vue                # login variants, home variants, redirect/errors
```

## WHERE TO LOOK
| Task | Location | Notes |
|------|----------|-------|
| Business CRUD screen | `src/views/<domain>/index.vue` | Usually imports matching `src/api/<domain>.js`. |
| Scheduling UI | `src/views/schedule/*.vue` | Main screen plus `PlanForm`, `CopyForm`, `PlusForm`, `ReplaceForm`, `StopForm`. |
| Questionnaire builder | `src/views/questionnaire/` | Custom drag/drop flow; see child AGENTS. |
| Form builder/codegen | `src/views/tool/build/`, `src/views/tool/gen/` | Builder has child AGENTS; generator pages call `/tool/gen`. |
| User/role permissions | `src/views/system/user`, `src/views/system/role` | Large RuoYi-style pages; tied to system API wrappers. |
| Login variants | `src/views/login.vue`, `login1.vue`, `userlogin.vue` | Multiple retained login implementations; verify route before editing. |
| Home variants | `src/views/index.vue`, `index_v1.vue`, `index_bak.vue` | Only `router/index.js` points home at `views/index`. |

## CONVENTIONS
- Vue 2 Options API with Element-UI components.
- Page names and visible labels are Chinese in business modules.
- Common helpers are prototype methods from `src/main.js`: `this.addDateRange`, `this.resetForm`, `this.msgSuccess`, `this.download`, etc.
- Permission controls may use `v-hasPermi` / `v-hasRole` from `src/directive/permission`.
- Pagination is globally registered as `Pagination`; toolbar as `RightToolbar`.
- Many screens mirror RuoYi table/search/dialog patterns; match the local file before copying from another domain.

## ANTI-PATTERNS
- Do not assume backup files are active (`index_bak.vue`, `index_v1.vue`, login variants). Check router/menu references first.
- Do not flatten dialogs into parent pages in scheduling/questionnaire/tool builders; those domains already split form panels/dialogs by workflow.
- Do not replace global prototype helper calls casually; they are used as project conventions.
- Do not rename Chinese labels or SVG icon names unless changing user-facing copy deliberately.

## HOTSPOTS
- `questionnaire/QuestionnaireItems.vue`: 900+ line questionnaire-specific builder.
- `tool/build/index.vue` and `tool/build/RightPanel.vue`: generic drag/drop form generator.
- `system/user/index.vue`, `system/role/index.vue`: large permission/account pages.
