# PROJECT KNOWLEDGE BASE

**Generated:** 2026-05-25
**Commit:** 03c2735
**Branch:** master

## OVERVIEW
Vue 2 + Vue CLI 4 admin frontend for an internet hospital management system, derived from RuoYi-Vue and customized with hospital, registration, scheduling, questionnaire, and payment domains.

## STRUCTURE
```
G:/hospital-web-admin/
├── src/main.js              # Vue bootstrap, global methods/components/plugins
├── src/permission.js        # route guard, token and dynamic route loading
├── src/router/index.js      # constant routes; backend routers loaded via store
├── src/api/                 # request wrappers by backend module
├── src/views/               # Element-UI pages by business domain
├── src/utils/request.js     # axios instance, token header, response normalization
├── src/utils/generator/     # form-code generation helpers used by builders
├── src/layout/              # RuoYi shell, sidebar, navbar, tags view
├── src/assets/icons/svg/    # svg-sprite source icons, includes Chinese names
└── vue.config.js            # Vue CLI webpack, proxy, svg-sprite config
```

## WHERE TO LOOK
| Task | Location | Notes |
|------|----------|-------|
| Add API endpoint wrapper | `src/api/<domain>.js` | Use `request({ url, method, params/data })`; many `/t/*` hospital endpoints use `qs.stringify` for POST. |
| Add page | `src/views/<domain>/index.vue` | Pair with an API module; most pages are Element-UI CRUD screens. |
| Auth/token behavior | `src/permission.js`, `src/store/modules/user.js`, `src/utils/auth.js` | Guard loads roles, dispatches `GenerateRoutes`, then `router.addRoutes`. |
| Backend response handling | `src/utils/request.js` | Expects `{ code, msg, data }`; returns `res.data` on code 200. |
| Menu routes | `src/api/menu.js`, `src/store/modules/permission.js`, `src/router/index.js` | Dynamic routes come from `/getRouters`. |
| Global helpers | `src/main.js`, `src/utils/ruoyi.js` | Helpers are mounted on `Vue.prototype`; views call `this.addDateRange`, `this.msgSuccess`, etc. |
| Icons | `src/assets/icons/svg`, `src/assets/icons/index.js`, `src/components/SvgIcon` | `vue.config.js` excludes this folder from default svg rule and loads sprite symbols as `icon-[name]`. |
| Form/questionnaire builders | `src/views/tool/build`, `src/views/questionnaire`, `src/utils/generator` | Drag/drop metadata drives generated Vue and questionnaire items. |

## CODE MAP
| Symbol | Type | Location | Role |
|--------|------|----------|------|
| `service` | axios instance | `src/utils/request.js` | Base API, bearer token, GET param serialization, code/message normalization. |
| `constantRoutes` | route list | `src/router/index.js` | Static hidden pages and home/profile/dict/job/gen edit routes. |
| `router.beforeEach` | guard | `src/permission.js` | Redirects unauthenticated users, loads user info and dynamic routes. |
| `Login/GetInfo/LogOut` | Vuex actions | `src/store/modules/user.js` | Token lifecycle and role/permission population. |
| `formConf`, `inputComponents`, `selectComponents`, `layoutComponents` | generator config | `src/utils/generator/config.js` | Source metadata for form builder and generator. |
| `QuestionnaireItems` | Vue component | `src/views/questionnaire/QuestionnaireItems.vue` | Questionnaire-specific drag/drop builder and save flow. |

## CONVENTIONS
- JavaScript and Vue single-file components; no TypeScript.
- Alias `@` resolves to `src` via `vue.config.js`.
- Mixed semicolon style exists. Match the touched file rather than normalizing.
- ESLint intentionally disables `no-unused-vars`, `no-useless-escape`, and `no-prototype-builtins`.
- Production emits warnings for `console`/`debugger`; development allows them.
- `publicPath` stays `/`; build output is `dist/static`.
- Dev server listens on `0.0.0.0:8080` unless env/npm config overrides port.
- Proxy uses `VUE_APP_BASE_API` and `VUE_APP_PROXY_TARGET`; `/image` also proxies to the same target.
- README still references RuoYi upstream and localhost `:80`; actual Vue CLI default here is port `8080` from config.

## ANTI-PATTERNS (THIS PROJECT)
- Do not replace `src/utils/request.js` return shape with raw axios responses; pages expect normalized `res.data` from backend payloads.
- Do not move `src/assets/icons` into the normal asset pipeline; svg-sprite-loader depends on the explicit webpack rule.
- Do not assume all POST bodies are JSON. Hospital `/t/*` modules frequently send `qs.stringify(data)`.
- Do not add broad documentation for every directory; parent docs cover low-density RuoYi shell/component folders.
- Do not use `rg` in this workspace unless installed; direct scan found it unavailable.

## UNIQUE STYLES
- Business domains use Chinese names and labels throughout views, API comments, and SVG icons.
- Hospital-specific modules use `/t/...` endpoints; RuoYi system/monitor/tool modules keep `/system`, `/monitor`, `/tool` endpoints and REST-ish verbs.
- Global user feedback uses prototype helpers (`msgSuccess`, `msgError`, `msgInfo`) alongside Element-UI `$message`/`$confirm`.
- Large form-builder screens use full-height three-column boards: left component palette, center drawing board, right property panel.

## COMMANDS
```bash
npm install
npm run dev
npm run build:stage
npm run build:prod
npm run preview
npm run lint
```

## NOTES
- No test script or test files were found; validation is lint/build/manual browser checks.
- LSP servers are configured but not installed in this environment; use AST-grep/direct file scans for symbol discovery.
- Current worktree was dirty before generation: `package-lock.json`, `src/utils/request.js`, `vue.config.js`, `.env`, `.eslintrc.js`, `.gitignore`, `.omo/`.
- Large hotspot files: `src/views/questionnaire/QuestionnaireItems.vue`, `src/views/tool/build/RightPanel.vue`, `src/views/tool/build/index.vue`, `src/views/system/user/index.vue`, `src/views/system/role/index.vue`.
