# Hospital Server

A Spring Boot based hospital management backend service, providing patient registration, appointment scheduling, payment, medical records, and WeChat / Alipay mini-program integration.

## Tech Stack

- Java 8+
- Spring Boot
- MyBatis-Plus
- Feign / OpenFeign
- MySQL
- JWT / Security
- WeChat Pay / Alipay SDK

## Getting Started

```bash
# clone the repository
git clone https://github.com/<your-org>/hospital-server.git

# import database
mysql -u root -p < hospital.sql

# run backend
cd hospital-server
mvn spring-boot:run
```

## Configuration

Core configurations are in:

- `hospital-admin/src/main/resources/application.yml`
- `hospital-admin/src/main/resources/application-dev.properties`
- `hospital-admin/src/main/resources/application-pro.properties`

Before running, replace placeholder values such as:

- WeChat MP / Mini Program appId, secret, template keys
- Alipay appId, private key, public key, tenant appId
- Database connection and Redis configuration

## API Docs

Backend controllers are located under:

- `hospital-admin/src/main/java/com/hospital/server/controller/`
- `hospital-app/src/main/java/com/hospital/server/controller/`

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
