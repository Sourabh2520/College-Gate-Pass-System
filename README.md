# 🎓 Student Management System

A full-stack web application for managing student records, built with **Spring Boot**, **React.js**, **MySQL**, and **JWT-based security**.

---

## 📁 Project Structure

```
student-management-system/
├── backend/                        # Spring Boot application
│   ├── src/main/java/com/studentms/
│   │   ├── StudentManagementSystemApplication.java
│   │   ├── config/
│   │   │   ├── SecurityConfig.java
│   │   │   └── DataInitializer.java
│   │   ├── controller/
│   │   │   ├── AuthController.java
│   │   │   └── StudentController.java
│   │   ├── service/
│   │   │   ├── StudentService.java
│   │   │   └── StudentServiceImpl.java
│   │   ├── repository/
│   │   │   ├── StudentRepository.java
│   │   │   └── AppUserRepository.java
│   │   ├── entity/
│   │   │   ├── Student.java
│   │   │   └── AppUser.java
│   │   ├── security/
│   │   │   ├── JwtUtils.java
│   │   │   ├── JwtAuthenticationFilter.java
│   │   │   ├── JwtAuthEntryPoint.java
│   │   │   └── UserDetailsServiceImpl.java
│   │   ├── dto/
│   │   │   ├── ApiResponse.java
│   │   │   ├── JwtResponse.java
│   │   │   └── LoginRequest.java
│   │   └── exception/
│   │       ├── ResourceNotFoundException.java
│   │       └── GlobalExceptionHandler.java
│   ├── src/main/resources/
│   │   └── application.properties
│   └── pom.xml
│
├── frontend/                       # React application
│   ├── public/
│   │   └── index.html
│   ├── src/
│   │   ├── context/
│   │   │   └── AuthContext.js
│   │   ├── services/
│   │   │   ├── api.js
│   │   │   ├── authService.js
│   │   │   └── studentService.js
│   │   ├── components/
│   │   │   ├── Navbar.js
│   │   │   └── ProtectedRoute.js
│   │   ├── pages/
│   │   │   ├── LoginPage.js
│   │   │   ├── DashboardPage.js
│   │   │   ├── StudentListPage.js
│   │   │   └── StudentFormPage.js
│   │   ├── App.js
│   │   ├── index.js
│   │   └── index.css
│   └── package.json
│
└── database/
    └── schema.sql                  # MySQL schema + sample data
```

---

## ⚙️ Tech Stack

| Layer      | Technology                          |
|------------|-------------------------------------|
| Backend    | Spring Boot 3.2, Java 17            |
| Frontend   | React 18, React Router 6            |
| Database   | MySQL 8.x                           |
| ORM        | Hibernate / Spring Data JPA         |
| Security   | Spring Security + JWT (JJWT 0.11.5) |
| HTTP Client| Axios                               |
| Build Tool | Maven                               |

---

## 🔐 Default Login Credentials

| Role  | Username | Password  | Permissions                    |
|-------|----------|-----------|-------------------------------|
| Admin | `admin`  | `admin123`| Full CRUD on students          |
| User  | `user`   | `user123` | View students only (read-only) |

> Passwords are BCrypt-encrypted. These accounts are auto-created on first startup.

---

## 🗃️ Step 1 — MySQL Database Setup

### Option A: Using the SQL script (recommended)

1. Open **MySQL Workbench** or any MySQL client
2. Connect to your MySQL server (default: `localhost:3306`)
3. Run the schema script:

```sql
SOURCE /path/to/student-management-system/database/schema.sql;
```

Or copy-paste the contents of `database/schema.sql` into your client and execute.

### Option B: Let Spring Boot auto-create tables

Skip the SQL script entirely. Spring Boot will auto-create tables on first run via Hibernate (`spring.jpa.hibernate.ddl-auto=update`).  
The `DataInitializer` bean will seed the default admin and user accounts automatically.

### Verify your MySQL credentials

Open `backend/src/main/resources/application.properties` and update if needed:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/student_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
spring.datasource.username=root
spring.datasource.password=root
```

Replace `root` / `root` with your actual MySQL username and password.

---

## 🚀 Step 2 — Running the Backend (Spring Boot)

### Prerequisites
- Java 17+ installed (`java -version`)
- Maven 3.6+ installed (`mvn -version`)
- MySQL running on port 3306

### Via Maven command line

```bash
cd student-management-system/backend

# Clean and build the project
mvn clean install

# Run the Spring Boot application
mvn spring-boot:run
```

Backend will start at: **http://localhost:8080/api**

### Verify it's running

```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin123"}'
```

You should receive a JSON response with a JWT token.

---

## 🖥️ Step 3 — Running the Frontend (React)

### Prerequisites
- Node.js 16+ installed (`node -v`)
- npm 8+ installed (`npm -v`)

```bash
cd student-management-system/frontend

# Install dependencies
npm install

# Start the development server
npm start
```

Frontend will open at: **http://localhost:3000**

> The `"proxy": "http://localhost:8080"` in `package.json` automatically forwards `/api` calls to the Spring Boot backend — no extra CORS configuration needed during development.

---

## 🔧 Step 4 — Importing Backend into Eclipse

1. Open **Eclipse IDE** (ensure Spring Tools 4 plugin is installed, or use Spring Tool Suite)
2. Go to **File → Import → Maven → Existing Maven Projects**
3. Browse to the `backend/` folder
4. Select `pom.xml` and click **Finish**
5. Eclipse will download all Maven dependencies automatically
6. Right-click the project → **Run As → Spring Boot App**

> **Tip:** If you see red errors on Lombok annotations, install the Lombok Eclipse plugin:
> - Download `lombok.jar` from https://projectlombok.org/download
> - Run: `java -jar lombok.jar` and follow the installer
> - Restart Eclipse

---

## 📡 API Endpoints Reference

### Authentication

| Method | URL               | Body                              | Auth Required |
|--------|-------------------|-----------------------------------|---------------|
| POST   | `/api/auth/login` | `{"username":"","password":""}` | No            |
| POST   | `/api/auth/logout`| —                                 | Yes           |

### Students

| Method | URL                    | Description         | Role Required     |
|--------|------------------------|---------------------|-------------------|
| GET    | `/api/students`        | Get all students    | ADMIN or USER     |
| GET    | `/api/students/{id}`   | Get student by ID   | ADMIN or USER     |
| POST   | `/api/students`        | Create new student  | ADMIN only        |
| PUT    | `/api/students/{id}`   | Update student      | ADMIN only        |
| DELETE | `/api/students/{id}`   | Delete student      | ADMIN only        |

### Example: Create a student

```bash
# First, login to get a token
TOKEN=$(curl -s -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"admin123"}' \
  | python3 -c "import sys,json; print(json.load(sys.stdin)['data']['token'])")

# Create a student
curl -X POST http://localhost:8080/api/students \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $TOKEN" \
  -d '{
    "name": "Rahul Kumar",
    "email": "rahul@example.com",
    "course": "B.Tech Computer Science",
    "mobile": "9876543210"
  }'
```

---

## 🌐 Frontend Pages

| Route                  | Page            | Access         |
|------------------------|-----------------|----------------|
| `/login`               | Login Page      | Public         |
| `/dashboard`           | Dashboard       | Authenticated  |
| `/students`            | Student List    | Authenticated  |
| `/students/add`        | Add Student     | Admin only     |
| `/students/edit/:id`   | Edit Student    | Admin only     |

---

## 🛡️ Security Architecture

```
Client Request
      │
      ▼
JwtAuthenticationFilter
      │ Extract "Authorization: Bearer <token>" header
      │ Validate JWT signature & expiry
      │ Load UserDetails from DB
      │ Set Authentication in SecurityContext
      ▼
Spring Security Filter Chain
      │ Check URL authorization rules
      │ ROLE_ADMIN → full access
      │ ROLE_USER  → GET only
      ▼
Controller → Service → Repository → MySQL
```

---

## 🐛 Troubleshooting

### "Access denied" on login
- Check MySQL is running: `mysql -u root -p`
- Verify credentials in `application.properties`
- Make sure the `student_db` database exists

### Frontend cannot connect to backend
- Ensure backend is running on port 8080
- Check the `"proxy"` field in `frontend/package.json` is `"http://localhost:8080"`
- Look for CORS errors in the browser console

### Lombok annotations not resolving in Eclipse
- Install Lombok Eclipse plugin (see Step 4 above)

### Port 8080 already in use
Change the port in `application.properties`:
```properties
server.port=8081
```
Then update `frontend/package.json` proxy accordingly.

### JWT token expired
- Default token expiry is 24 hours (86400000 ms)
- Logging out and back in will issue a fresh token
- Adjust `app.jwt.expiration` in `application.properties`

---

## 📦 Build for Production

### Backend JAR
```bash
cd backend
mvn clean package -DskipTests
java -jar target/student-management-system-1.0.0.jar
```

### Frontend production build
```bash
cd frontend
npm run build
# Serve the build/ folder with any static file server
```

---

## 📝 Notes

- The JWT secret in `application.properties` is for development only. Change it before deploying to production.
- Passwords in `schema.sql` are pre-hashed with BCrypt — do not modify them manually.
- The frontend uses React Router v6 with `BrowserRouter` — configure your web server to redirect all paths to `index.html` for production deployment.
