# AGENTS.md -- Internet Hospital Client (互联网医院客户端)

## Project Overview

uni-app (Vue 2) cross-platform client for an Internet hospital. Targets H5, WeChat Mini Program, Alipay Mini Program, and App. Built on uView UI 1.x.

## Quick Start

No dev scripts in `package.json`. Use standard uni-app CLI:

```bash
# H5 dev (with proxy to backend)
npm run dev:h5

# WeChat mini program
npm run dev:mp-weixin

# Alipay mini program (requires Alipay IDE)
npm run dev:mp-alipay

# Build for production
npm run build:h5
npm run build:mp-weixin
npm run build:mp-alipay
```

## Framework & Conventions

- **Vue 2** (Options API, no `<script setup>`, no Composition API)
- **uView UI 1.x** components auto-imported via easycom: `<u-button>`, `<u-icon>`, `<u-navbar>`, etc. See `pages.json` easycom config for pattern `^u-(.*)`.
- **@uni-ui/code-ui** for barcode/qrcode: `<w-barcode>`, `<w-qrcode>` (pattern `^w-(.*)`).
- **JavaScript only** -- no TypeScript anywhere.
- Page style blocks use **Stylus** (`.styl`) on older pages, **SCSS** (`.scss`) on newer ones -- both coexist.
- CSS values: `rpx` (responsive pixel) for dimensions, `PX` (capital PX) for font sizes to bypass uni-app px-to-rpx transform.

## Architecture

### Page Structure

- **4 tab pages** (`pages/hospital/home`, `visit`, `message`, `user`) -- defined in `pages.json` tabBar.
- **Main pages** under `pages/hospital/` -- ~24 page files (registration, appointments, doctor/patient selection, NHSAMP payment).
- **SubPackages** under `pages/hospital_sub1/` -- lazy-loaded pages for reports, inpatient records, questionnaires, DICOM viewer, COVID-19 check, etc.

### State Management (Vuex)

Store at `store/index.js`. Key state keys (persisted to `uni.getStorageSync('lifeData')`):

- `vuex_user` -- user info
- `vuex_user_aliapp` -- Alipay user info
- `vuex_token` -- auth token
- `vuex_order_path` -- Alipay insurance payment return path

Write via `this.$u.vuex('vuex_key', value)` -- a mixin wrapper around `$store.commit('$uStore', { name, value })`.

### HTTP Layer

- uView's `$u.http` wrapper, configured in `common/http.interceptor.js`.
- Bearer token injected in request interceptor from `vm.vuex_token`.
- API endpoints defined in `common/http.api.js` as functions on `vm.$u.api` (accessed as `this.$u.api.*`).
- All endpoints prefixed `/api/`. Proxy config in `vue.config.js` rewrites `/api` to `http://127.0.0.1:9091`.
- API response standard: `{ succeed: boolean, data: any, codeMsg?: string }`.

### Platform Conditionals

Cross-platform code uses uni-app preprocessor comments:

```vue
<!-- #ifdef MP-WEIXIN -->
  WeChat-only code
<!-- #endif -->

<!-- #ifdef MP-ALIPAY -->
  Alipay-only code
<!-- #endif -->

<!-- #ifdef H5 -->
  H5-only code
<!-- #endif -->
```

### Key Dependencies

| Package | Purpose |
|---|---|
| `uview-ui` | UI component library (vendored, not npm -- in `uview-ui/` dir) |
| `mp-html` | Rich text rendering for doctor introductions |
| `dayjs` | Date formatting |
| `jweixin-module` | WeChat JS-SDK for H5 (sharing, location, payment) |
| `vue-i18n` | i18n with zh/en locales |
| `vconsole` | Debug panel (commented out in main.js for production) |
| `query-string` | URL param serialization |
| `vue-pdf` | PDF viewer (Health check reports) |

## Important Gotchas

### Payment

Single unified `payment()` mixin in `common/payment.js`. Supports WeChat Pay (MP-WEIXIN / H5), Alipay (MP-ALIPAY), and Alipay medical insurance (nhsamp). Platform branching via `//#ifdef` preprocessor comments -- never mix platforms in the same code path.

For Alipay insurance (nhsamp) flow:
1. Pre-pay API call
2. Navigate to `nhsampLoad` for auth callback
3. Order page at `nhsampOrder`
4. Payment result at `nhsampResult`

H5 WeChat Pay uses `WeixinJSBridge.invoke('getBrandWCPayRequest', ...)` via `wxh5payment.js`.

### Auth Flow

- **WeChat MP**: `uni.login()` -> server sign-in with code -> store token
- **Alipay MP**: `uni.login({ scopes })` -> optional auth_user + nhsamp scopes
- **H5**: Backend redirect to WeChat OAuth -> callback with openId -> server sign-in
- In `App.vue` `onShow`, sign-in is called automatically for each platform via conditionals.

### Hospital-Specific Features

- `common/setting.js` has `hospitalFlag` (1 = Ruzhou Maternal hospital, 0 = other hospitals) which conditionally shows/hides features like questionnaires and health reports.
- Multiple hospital API base URLs are commented out in `setting.js` and `http.interceptor.js`. Set `requestApiUrl` for your target.

### DICOM Viewer

Custom component at `components/yuanzhen-dcmView/` using cornerstone.js libraries (vendored in `dist/`). Pages under `pages/hospital_sub1/Dicom*`. Mock data in `common/mock.js`.

### Development Notes

- `vue.config.js` has `disableHostCheck: true` for LAN/H5 debugging on mobile devices.
- `manifest.json` `transformPx: false` -- pixel values are not transformed.
- `manifest.json` uses `node-sass` (deprecated) -- avoid adding new sass dependencies.
- `template.h5.html` includes `TouchEmulator` script for mobile hover simulation (production only -- commented for dev).
- Configure `VConsole` in `main.js` for debug output during development.

### No Tests

No test infrastructure exists. `package.json` test script is a no-op. Do not rely on or reference test commands.

## Team Conventions (Inferred)

- Commits are in Chinese + English mixed (feature descriptions in Chinese, type prefix in English).
- Author/copyright headers with "StephenChen" on newer files.
- No linter/formatter config detected -- follow existing code style.
- No CI/CD -- manual build & deploy.
