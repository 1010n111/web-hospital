# Hospital System

A hospital management system with admin backend and patient-facing H5/WeChat mini-program frontends. Built with Spring Boot and uni-app.

## Project Structure

```
F:\web-hospital\
├── hospital-server/          # Backend (Spring Boot + MyBatis-Plus)
│   ├── hospital-admin/       # Management backend service
│   ├── hospital-app/         # Patient app API service
│   ├── hospital-common/      # Shared libraries and utilities
│   └── hospital-his/         # HIS integration module
├── hospital-web-admin/       # Admin frontend (Vue 2 + Element UI)
├── hospital-web-wx-h5/       # Patient frontend (uni-app, WeChat H5 / mini-program)
├── hospital.sql              # Database schema and seed data
└── OPENSOURCE_CHECKLIST.md   # Pre-release sanitization checklist
```

## Tech Stack

| Component | Stack |
|-----------|-------|
| Backend | Java 8+, Spring Boot, MyBatis-Plus, MySQL, JWT |
| Admin Frontend | Vue 2, Element UI, uView |
| Patient Frontend | uni-app, uView, Vue 2 |

## Prerequisites

- JDK 8+
- Maven 3.6+
- Node.js 12+
- MySQL 5.7+
- Redis (optional)

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/<your-org>/hospital-system.git
cd hospital-system
```

### 2. Database setup

```bash
mysql -u root -p < hospital.sql
```

Update database connection in:

- `hospital-server/hospital-admin/src/main/resources/application-dev.properties`

### 3. Run backend

```bash
cd hospital-server
mvn spring-boot:run
```

### 4. Run admin frontend

```bash
cd hospital-web-admin
npm install
npm run serve
```

### 5. Run patient frontend

```bash
cd hospital-web-wx-h5
npm install
npm run dev:mp-weixin
```

## Configuration

### Backend

Core configs are in `hospital-server/hospital-admin/src/main/resources/`:

- `application.yml` - Spring profiles
- `application-dev.properties` - Development overrides
- `application-pro.properties` - Production overrides

Before deploying, replace placeholders for:

- WeChat MP / Mini Program credentials
- Alipay appId, keys, and medical payment config
- Database connection and Redis settings

### Patient Frontend

Base URL and feature flags are in:

- `hospital-web-wx-h5/common/setting.js`
- `hospital-web-wx-h5/common/http.interceptor.js`

Platform app IDs are in `hospital-web-wx-h5/manifest.json`.

## API Docs

Backend controllers are under:

- `hospital-server/hospital-admin/src/main/java/com/hospital/server/controller/`
- `hospital-server/hospital-app/src/main/java/com/hospital/server/controller/`

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

## License

MIT License. See [LICENSE](LICENSE) for details.
