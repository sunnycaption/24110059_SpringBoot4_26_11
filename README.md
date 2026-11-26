# 24110059_SpringBoot4_26_11

## Spring Boot 4 + JSP/JSTL + Spring Data JPA + SQL Server

> **Student ID:** 24110059  
> **Framework:** Spring Boot 4.0.10  
> **View Engine:** JSP/JSTL  
> **Database:** SQL Server  
> **UI:** Bootstrap 5 (CDN)

---

## 📋 Features

### Phase 1: Authentication
- ✅ User Registration with form validation & BCrypt password hashing
- ✅ User Login with session-based authentication
- ✅ Logout (session invalidation)
- ✅ Role-based access control (`ADMIN` / `USER`)
- ✅ `HandlerInterceptor` protects `/admin/**` routes

### Phase 2: Admin CRUD with Search & Pagination
- ✅ **Category Management** (`/admin/categories`): List, Search, Create, Edit, Delete with pagination (5 items/page)
- ✅ **User Management** (`/admin/users`): List, Search (by username/fullname/email), Create, Edit, Delete with pagination
- ✅ Smart password handling: leave empty on edit to keep current password

---

## 🚀 How to Run

### Prerequisites
- **JDK 21** (or 17+)
- **Maven 3.9+**
- **SQL Server** (running on `localhost:1433`, user `sa`, password `1234567@a$`)

### Step 1: Setup Database
1. Open SQL Server Management Studio (SSMS)
2. Run the file `database.sql` to create database `SpringBoot4DB` with sample data

### Step 2: Configure Connection (if needed)
Edit `src/main/resources/application.properties`:
```properties
spring.datasource.url=jdbc:sqlserver://localhost:1433;databaseName=SpringBoot4DB;encrypt=true;trustServerCertificate=true
spring.datasource.username=sa
spring.datasource.password=1234567@a$
```

### Step 3: Build & Run
```bash
mvn clean package -DskipTests
mvn spring-boot:run
```

### Step 4: Access the application
Open browser: **http://localhost:8080**

---

## 🔐 Test Accounts

| Username | Password | Role |
|----------|----------|------|
| `admin` | `123456` | ADMIN |
| `user01` | `123456` | USER |

---

## 📁 Project Structure

```
src/main/java/com/myclass/
├── SpringBoot4Application.java
├── config/
│   ├── AdminInterceptor.java
│   └── WebMvcConfig.java
├── controller/
│   ├── AuthController.java
│   ├── AdminCategoryController.java
│   └── AdminUserController.java
├── entity/
│   ├── User.java
│   └── Category.java
├── repository/
│   ├── UserRepository.java
│   └── CategoryRepository.java
└── service/
    ├── UserService.java
    └── CategoryService.java

src/main/webapp/WEB-INF/views/
├── login.jsp
├── register.jsp
├── home.jsp
└── admin/
    ├── category-list.jsp
    ├── category-form.jsp
    ├── user-list.jsp
    └── user-form.jsp
```

---

## 🛠 Tech Stack
- **Spring Boot 4.0.10** (Spring Framework 7, Jakarta EE 11)
- **Spring Data JPA** + Hibernate
- **JSP/JSTL** (Jakarta tags)
- **SQL Server** (MSSQL JDBC)
- **BCrypt** (jBCrypt) for password hashing
- **Bootstrap 5.3** (CDN)
- **JDK 21**
