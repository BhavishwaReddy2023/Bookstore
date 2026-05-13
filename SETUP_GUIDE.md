# Book Store System - Complete Setup Guide

## 📋 Project Overview

This is a beginner-friendly Book Store System web application built with:
- **Backend:** Java Servlets + JSP
- **Database:** MySQL with JDBC
- **Server:** Apache Tomcat
- **Frontend:** HTML/CSS + JavaScript validation
- **Architecture:** Simple Servlet-JSP pattern (No frameworks)

---

## 🗂️ Project Structure

```
BookStore/
├── WebContent/
│   ├── register.jsp          # User registration page
│   ├── login.jsp             # User login page
│   ├── dashboard.jsp         # Main dashboard page
│   ├── addBook.jsp           # Add book form
│   ├── viewBooks.jsp         # Display books list
│   ├── style.css             # Simple CSS styling
│   └── WEB-INF/
│       └── web.xml           # Servlet configuration
│
└── src/
    ├── servlet/
    │   ├── RegisterServlet.java  # Handle user registration
    │   ├── LoginServlet.java     # Handle user login
    │   ├── AddBookServlet.java   # Handle adding books
    │   └── LogoutServlet.java    # Handle logout
    │
    └── util/
        └── DBConnection.java     # JDBC database connection utility
```

---

## 📦 Prerequisites

1. **Java JDK** (Version 8 or higher)
2. **Apache Tomcat** (Version 9.0 or higher)
3. **MySQL Server** (Version 5.7 or higher)
4. **MySQL JDBC Driver** (mysql-connector-java.jar)
5. **VS Code** (with Java extensions)

---

## 🔧 Step-by-Step Setup

### Step 1: Install MySQL and Create Database

1. Install MySQL Server from: https://dev.mysql.com/downloads/mysql/
2. Open MySQL Command Prompt or MySQL Workbench
3. Run the SQL queries from `DATABASE_SETUP.sql` file:
   ```sql
   CREATE DATABASE IF NOT EXISTS bookstore;
   USE bookstore;
   
   -- Create users table
   CREATE TABLE IF NOT EXISTS users (
       id INT PRIMARY KEY AUTO_INCREMENT,
       name VARCHAR(100) NOT NULL,
       email VARCHAR(100) NOT NULL UNIQUE,
       phone VARCHAR(10) NOT NULL,
       password VARCHAR(100) NOT NULL,
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   );
   
   -- Create books table
   CREATE TABLE IF NOT EXISTS books (
       id INT PRIMARY KEY AUTO_INCREMENT,
       book_name VARCHAR(200) NOT NULL,
       author VARCHAR(100) NOT NULL,
       price DECIMAL(10, 2) NOT NULL,
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   );
   ```

### Step 2: Download and Configure Tomcat

1. Download Apache Tomcat from: https://tomcat.apache.org/
2. Extract to a folder (e.g., `C:\tomcat` or `/usr/local/tomcat`)
3. Note the Tomcat installation path - you'll need it later

### Step 3: Download MySQL JDBC Driver

1. Download from: https://dev.mysql.com/downloads/connector/j/
2. Extract `mysql-connector-java-8.x.x.jar`
3. Copy the `.jar` file to: `BookStore\WebContent\WEB-INF\lib\` folder

### Step 4: Set Up VS Code

1. Install required VS Code extensions:
   - Extension Pack for Java (by Microsoft)
   - Apache Tomcat for Java (by Microsoft)

2. Configure Java Project:
   - Open Command Palette (Ctrl + Shift + P)
   - Search for "Java: Configure Classpath"
   - Add the MySQL JDBC driver jar file

### Step 5: Configure JDBC Connection

In `src/util/DBConnection.java`, modify these lines if needed:
```java
private static final String DB_URL = "jdbc:mysql://localhost:3306/bookstore";
private static final String DB_USER = "root";
private static final String DB_PASSWORD = ""; // Add your MySQL password if set
```

### Step 6: Compile and Deploy

#### Option A: Using VS Code with Tomcat Extension

1. Open the BookStore folder in VS Code
2. Right-click on project → Compile Java project
3. Right-click on `web.xml` → Run on Apache Tomcat

#### Option B: Manual Deployment

1. Create a folder: `C:\tomcat\webapps\BookStore`
2. Copy all files from `BookStore/WebContent/` to this folder
3. Create folder structure:
   - `C:\tomcat\webapps\BookStore\WEB-INF\classes\servlet\`
   - `C:\tomcat\webapps\BookStore\WEB-INF\classes\util\`
4. Copy compiled `.class` files to respective folders
5. Restart Tomcat

### Step 7: Start Tomcat Server

#### Windows:
```batch
cd C:\tomcat\bin
startup.bat
```

#### Linux/Mac:
```bash
cd /path/to/tomcat/bin
./startup.sh
```

Check: http://localhost:8080 (Tomcat should be running)

### Step 8: Access the Application

Open browser and go to:
```
http://localhost:8080/BookStore/register.jsp
```

---

## 🚀 Application Workflow

### User Flow:

1. **Register** (register.jsp)
   - User enters: Name, Email, Phone, Password
   - JavaScript validates the input
   - Data saved to `users` table via RegisterServlet
   - Success → Redirect to login page

2. **Login** (login.jsp)
   - User enters: Email, Password
   - LoginServlet validates credentials from database
   - Success → Create session with username
   - Redirect to dashboard

3. **Dashboard** (dashboard.jsp)
   - Shows: "Welcome, [Username]"
   - Provides menu links:
     - Add Book
     - View Books
     - Logout

4. **Add Book** (addBook.jsp)
   - User enters: Book Name, Author, Price
   - AddBookServlet saves to `books` table
   - Redirect back to dashboard

5. **View Books** (viewBooks.jsp)
   - Display all books in HTML table
   - Shows: ID, Name, Author, Price

6. **Logout** (LogoutServlet)
   - Invalidate session
   - Redirect to login page

---

## 📝 Important Notes

### Default Credentials (from sample data):
- Email: john@example.com
- Password: password123

OR

- Email: jane@example.com
- Password: password123

### Session Management:
- Session timeout: 30 minutes
- Session stores: username, userId
- Any unlogged user trying to access protected pages → redirected to login.jsp

### Database Connection:
- Uses JDBC (Java Database Connectivity)
- PreparedStatement prevents SQL injection
- Connection pooling not used (beginner-level)
- Manual connection opening/closing

---

## 🐛 Troubleshooting

### Issue 1: "Class not found: com.mysql.cj.jdbc.Driver"
**Solution:** 
- Check MySQL JDBC jar is in `WEB-INF/lib/`
- Restart Tomcat
- Clear Tomcat work folder: `C:\tomcat\work\Catalina\localhost\BookStore\`

### Issue 2: "Connection refused"
**Solution:**
- Verify MySQL is running
- Check DB_URL in DBConnection.java
- Verify username and password

### Issue 3: "404 - Page not found"
**Solution:**
- Check servlet mapping in web.xml
- Verify form action attribute matches servlet mapping
- Restart Tomcat

### Issue 4: "Table doesn't exist"
**Solution:**
- Run DATABASE_SETUP.sql to create tables
- Verify database name in DB_URL

---

## 📚 Key Concepts Explained

### 1. Servlet
- Java class that handles HTTP requests/responses
- Acts as controller between JSP (view) and database
- Methods: doGet(), doPost()

### 2. JSP (Java Server Pages)
- HTML template with embedded Java code
- Generates dynamic HTML
- Can access session and request objects

### 3. JDBC (Java Database Connectivity)
- API to connect and execute queries on database
- PreparedStatement: Safe way to execute SQL (prevents SQL injection)
- ResultSet: Object containing query results

### 4. Session
- Way to maintain user data across multiple page requests
- Stored on server
- Identified by JSESSIONID cookie
- Timeout after specified duration

### 5. web.xml
- Deployment descriptor
- Configures servlet mappings
- Maps URL patterns to servlet classes
- Defines session configuration

---

## 🎓 Viva Q&A

### Q1: What is a Servlet?
**Ans:** Servlet is a Java class that extends HttpServlet and handles HTTP requests. It processes the request, interacts with the database or business logic, and returns a response. It acts as a controller in web applications. Methods: doGet() for GET requests, doPost() for POST requests.

### Q2: What is the difference between JSP and Servlet?
**Ans:**
- **JSP:** HTML file with embedded Java. Easy for UI. Converted to Servlet at runtime.
- **Servlet:** Pure Java class. Used for logic. More complex for UI.
- **In simple terms:** JSP is for presentation, Servlet is for processing.

### Q3: What is JDBC?
**Ans:** JDBC (Java Database Connectivity) is an API that allows Java programs to interact with databases. It provides methods to:
- Connect to database (DriverManager.getConnection())
- Execute SQL queries (PreparedStatement)
- Retrieve results (ResultSet)
- Handle exceptions

### Q4: What is a Session?
**Ans:** Session is a way to store user-specific data on the server across multiple HTTP requests. Once a user logs in, their information (like username) is stored in session. It persists until user logs out or session times out.

### Q5: Why is JavaScript validation used?
**Ans:** 
- Validates input on client-side before sending to server
- Reduces unnecessary server requests
- Provides instant feedback to user
- Improves user experience
- Note: Server-side validation is also needed for security

### Q6: What is PreparedStatement?
**Ans:** PreparedStatement is a precompiled SQL statement. Benefits:
- Prevents SQL injection attacks
- Better performance (pre-compiled)
- Handles special characters automatically
- Safer than concatenating strings in SQL

### Q7: What is the purpose of web.xml?
**Ans:** web.xml is deployment descriptor that:
- Configures servlet mappings (URL patterns)
- Defines error pages
- Sets context parameters
- Configures session tracking mode
- Specifies welcome files

### Q8: What does "session.getAttribute()" do?
**Ans:** It retrieves the value stored in session with the given key. Example:
```java
String username = (String) session.getAttribute("username");
```

### Q9: What is the difference between request.getParameter() and session.getAttribute()?
**Ans:**
- **getParameter():** Gets data from current HTTP request (form data, URL parameters)
- **getAttribute():** Gets data stored in session (persists across requests)

### Q10: Why do we check if session is null before accessing it?
**Ans:** If user is not logged in, session might not exist or might be null. Checking prevents NullPointerException and helps enforce security (redirect unlogged users to login page).

---

## 📖 Additional Resources

- Java Servlets: https://www.oracle.com/java/technologies/servlets.html
- JSP Guide: https://javaee.github.io/glassfish/doc/javaee-tutorial/
- JDBC Tutorial: https://docs.oracle.com/javase/tutorial/jdbc/
- Apache Tomcat: https://tomcat.apache.org/
- MySQL Documentation: https://dev.mysql.com/doc/

---

**Happy Learning! 🎉**
