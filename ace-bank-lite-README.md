# Ace Bank Lite

Ace Bank Lite is a Java web application that simulates core online-banking functionality — account login, deposits, withdrawals, transfers, transaction history, loan applications, and account recovery — built with Jakarta Servlets and JSP on top of a MySQL database.

## Features

- **User authentication** – Session-based login with BCrypt password hashing
- **Account dashboard** – View balance and recent transaction history
- **Deposits, withdrawals & transfers** – Core banking operations between accounts
- **Loan applications** – Submit loan requests by type
- **Account recovery** – Forgot-password flow via email
- **Email notifications** – SMTP-based mail delivery (with a diagnostic endpoint for testing)
- **Centralized error handling** – Custom error page for 404/500/uncaught exceptions

## Tech Stack

- **Language:** Java 21
- **Web layer:** Jakarta Servlets 6.0, JSP, JSTL
- **Database:** MySQL, accessed via MyBatis-style externalized SQL (`queries.yaml`)
- **Security:** jBCrypt for password hashing
- **Email:** Jakarta Mail (Angus) over SMTP
- **Build:** Maven (packaged as a `.war`)
- **Utilities:** Apache Commons Lang3, SnakeYAML, Lombok

## Project Structure

```
ace-bank-lite/
├── src/main/java/com/acebank/lite/
│   ├── controllers/     # Servlets: Home, Login, Logout, SignUp, Deposit, Loan, ErrorHandler, MailDiagnostic
│   ├── dao/              # Data access layer (BankUserDao)
│   ├── filters/           # AuthFilter — protects authenticated routes
│   ├── models/            # Account, User, Transaction, LoginResult, ServiceResponse, AccountRecoveryDTO
│   ├── service/           # BankService — core banking business logic
│   └── util/               # ConfigLoader, ConnectionManager, QueryLoader, MailUtil, PasswordUtil
├── src/main/resources/
│   ├── application-dev.properties.template   # Copy to application-dev.properties and fill in
│   └── sql/
│       ├── queries.yaml               # Externalized SQL statements
│       └── schema_initializer.sql     # Database schema
└── src/main/webapp/
    ├── index.jsp, login.jsp, sign-up.jsp, error.jsp
    └── WEB-INF/views/     # Home.jsp, Loan.jsp, forgot-password.jsp
```

## Getting Started

### Prerequisites

- JDK 21
- Maven
- MySQL Server
- A servlet container / application server (e.g. Apache Tomcat 10+) that supports Jakarta EE 10, since this project is packaged as a `.war`
- A Gmail (or other SMTP) account for sending mail, using an app password

### Setup

1. **Create the database** using the provided schema:
   ```bash
   mysql -u root -p < src/main/resources/sql/schema_initializer.sql
   ```

2. **Configure your local properties.** Copy the template and fill in your own values:
   ```bash
   cp src/main/resources/application-dev.properties.template src/main/resources/application-dev.properties
   ```
   Then edit `application-dev.properties`:
   ```properties
   # Email Configuration
   mail.default.address=your-email@gmail.com
   mail.google.app.password=your-gmail-app-password

   # Database Configuration
   db.url=jdbc:mysql://localhost:3306/acebank_lite
   db.user=root
   db.password=your-db-password
   ```
   This file is already excluded via `.gitignore` — never commit it with real credentials.

3. **Build the WAR file:**
   ```bash
   mvn clean package
   ```
   The output `LaceBank.war` will be in the `target/` directory.

4. **Deploy** the WAR to your servlet container (e.g. drop it into Tomcat's `webapps/` directory), then visit:
   ```
   http://localhost:8080/LaceBank
   ```

## Key Endpoints

| Path              | Description                          |
|-------------------|----------------------------------------|
| `/`                | Landing page (`index.jsp`)             |
| `/Login`          | Login servlet                          |
| `/Logout`         | Logs out the current session           |
| `/signup`         | New user registration                  |
| `/home`           | Authenticated dashboard                |
| `/deposit`        | Deposit funds                          |
| `/loans`          | Loan application                       |
| `/test-mail`      | SMTP configuration diagnostic          |
| `/error-handler`  | Centralized error page (404/500)       |

## Security Notes

- `application-dev.properties` (containing real DB and email credentials) is excluded from version control by `.gitignore` — only the `.template` file is committed.
- Passwords are hashed using BCrypt (jBCrypt) before storage; plaintext passwords are never persisted.
- Authenticated routes are protected by `AuthFilter`.

## License

This project is available for personal and educational use. Add a license of your choice (e.g. MIT) if you plan to open-source it.
