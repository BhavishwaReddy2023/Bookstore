# Book Store System - Quick Reference Guide

## 🏃 Quick Start (5 minutes)

### 1. Database Setup
```sql
-- Run these in MySQL
CREATE DATABASE bookstore;
USE bookstore;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(10) NOT NULL,
    password VARCHAR(100) NOT NULL
);

CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);
```

### 2. Folder Structure Quick Check
```
BookStore/
├── WebContent/
│   ├── register.jsp
│   ├── login.jsp
│   ├── dashboard.jsp
│   ├── addBook.jsp
│   ├── viewBooks.jsp
│   ├── style.css
│   └── WEB-INF/
│       ├── web.xml
│       └── lib/
│           └── mysql-connector-java-X.X.X.jar
├── src/
│   ├── servlet/
│   │   ├── RegisterServlet.java
│   │   ├── LoginServlet.java
│   │   ├── AddBookServlet.java
│   │   └── LogoutServlet.java
│   └── util/
│       └── DBConnection.java
└── Compiled classes in WEB-INF/classes/
```

### 3. Compile Java Files
```bash
# Using javac from command line
javac -cp "path\to\mysql-connector.jar" src/util/DBConnection.java
javac -cp "path\to\mysql-connector.jar" src/servlet/*.java
```

### 4. Start Services
```bash
# Start MySQL
mysql -u root -p

# Start Tomcat (Windows)
cd tomcat\bin && startup.bat

# Start Tomcat (Linux)
cd tomcat/bin && ./startup.sh
```

### 5. Access Application
```
http://localhost:8080/BookStore/register.jsp
```

---

## 📝 File Purpose Summary

| File | Purpose | Type |
|------|---------|------|
| RegisterServlet.java | Handle user registration | Servlet |
| LoginServlet.java | Handle user login & session | Servlet |
| AddBookServlet.java | Handle adding books | Servlet |
| LogoutServlet.java | Handle user logout | Servlet |
| DBConnection.java | Database connection utility | Utility |
| register.jsp | User registration form | JSP |
| login.jsp | User login form | JSP |
| dashboard.jsp | Main dashboard page | JSP |
| addBook.jsp | Add book form | JSP |
| viewBooks.jsp | Display books list | JSP |
| style.css | Simple styling | CSS |
| web.xml | Servlet configuration | Config |

---

## 🔌 Servlet Mappings Reference

```
Form Action → Servlet Mapping → Servlet Class
register.jsp → /register → RegisterServlet
login.jsp → /login → LoginServlet
addBook.jsp → /addbook → AddBookServlet
dashboard.jsp → /logout → LogoutServlet
```

---

## 💾 Database Connection String
```
jdbc:mysql://localhost:3306/bookstore
User: root
Password: (leave empty or add your password)
```

---

## 🔑 Test Credentials (After Running SQL)
```
Email: john@example.com
Password: password123

OR

Email: jane@example.com
Password: password123
```

---

## ❌ Common Errors & Solutions

| Error | Cause | Solution |
|-------|-------|----------|
| ClassNotFoundException: com.mysql.cj.jdbc.Driver | MySQL JAR missing | Add mysql-connector-java.jar to WEB-INF/lib/ |
| SQLException: Connection refused | MySQL not running | Start MySQL server |
| 404 Not Found | Servlet mapping wrong | Check web.xml servlet-mapping |
| NullPointerException on getAttribute | Session is null | User not logged in, redirect to login |
| Table doesn't exist | Database not created | Run DATABASE_SETUP.sql |
| Email already exists error | Duplicate email | Use different email for registration |

---

## 🔄 Application Flow Diagram

```
START
  ↓
register.jsp → RegisterServlet → Save to users table
  ↓
login.jsp → LoginServlet → Check credentials → Create session
  ↓
dashboard.jsp → View menu (only if logged in)
  ├→ addBook.jsp → AddBookServlet → Save to books table
  ├→ viewBooks.jsp → Display books from database
  └→ logout → LogoutServlet → Invalidate session → Redirect to login
```

---

## 📋 Form Validation Summary

### JavaScript Validation
```javascript
// register.jsp
- Name: Not empty
- Email: Valid format (contains @ and .)
- Phone: Exactly 10 digits
- Password: Minimum 6 characters

// login.jsp
- Email: Not empty + valid format
- Password: Not empty

// addBook.jsp
- Book Name: Not empty
- Author: Not empty
- Price: Valid number > 0
```

### Server-side Validation
```java
// RegisterServlet
- All fields checked in servlet
- Email uniqueness checked in database

// LoginServlet
- Email and password verified from database

// AddBookServlet
- Verify user logged in
- Validate price is valid number
```

---

## 🎯 Key Variables & Methods

### Session Variables
```java
session.getAttribute("username")  // Get logged-in username
session.getAttribute("userId")    // Get logged-in user ID
session.setAttribute("key", value) // Set session variable
session.invalidate()               // Clear session (logout)
```

### Request Variables
```java
request.getParameter("fieldName")  // Get form data
request.getSession()               // Get session object
request.getSession(false)          // Get session only if exists
```

### Database Operations
```java
DBConnection.getConnection()       // Get DB connection
PreparedStatement.executeQuery()   // SELECT query
PreparedStatement.executeUpdate()  // INSERT/UPDATE query
ResultSet.next()                   // Move to next row
ResultSet.getXXX("columnName")     // Get column value
```

---

## 📞 Support Information

**If forms don't submit:**
1. Check browser console (F12) for JavaScript errors
2. Check Tomcat logs in `tomcat/logs/`
3. Verify servlet mapping in web.xml

**If database operations fail:**
1. Verify MySQL is running
2. Check credentials in DBConnection.java
3. Verify database and tables exist
4. Check MySQL error log

**If pages don't load:**
1. Check Tomcat is running (http://localhost:8080)
2. Check URL path matches Tomcat deployment folder
3. Check file names match exactly (case-sensitive)
4. Clear browser cache (Ctrl+Shift+Del)

---

## 📚 Learning Path

**After mastering this project, learn:**
1. Spring Framework (Spring Boot)
2. Hibernate (ORM)
3. Maven/Gradle (Build tools)
4. REST APIs
5. JUnit (Testing)
6. Design Patterns
7. Microservices

---

**Project Completion Status: ✅ READY TO DEPLOY**

