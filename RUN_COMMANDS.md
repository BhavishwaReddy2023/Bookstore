# 🚀 Book Store System - Command Execution Guide

## Step-by-Step Commands to Run the Project

### ✅ STEP 1: Start MySQL Server

**Windows (Command Prompt as Administrator):**
```cmd
net start MySQL80
```
OR
```cmd
"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe"
```

**Linux/Mac:**
```bash
sudo systemctl start mysql
# OR
brew services start mysql-community-server
```

### ✅ STEP 2: Create Database and Tables

**Open MySQL Command Line:**

**Windows (PowerShell):**
```powershell
mysql -u root -p
```

**Linux/Mac:**
```bash
mysql -u root -p
```

**Then execute these SQL commands:**
```sql
CREATE DATABASE IF NOT EXISTS bookstore;
USE bookstore;

CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(10) NOT NULL,
    password VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data
INSERT INTO users (name, email, phone, password) VALUES 
('John Doe', 'john@example.com', '9876543210', 'password123'),
('Jane Smith', 'jane@example.com', '9988776655', 'password123');

INSERT INTO books (book_name, author, price) VALUES 
('Java Programming', 'Herbert Schildt', 500.00),
('The Great Gatsby', 'F. Scott Fitzgerald', 350.00);

-- Verify data
SELECT * FROM users;
SELECT * FROM books;

-- Exit MySQL
EXIT;
```

### ✅ STEP 3: Compile Java Files

**Navigate to project directory in PowerShell/Command Prompt:**

```powershell
cd c:\coding\WT-External\BookStore
```

**Compile Utility Class FIRST:**
```powershell
javac -d "WebContent\WEB-INF\classes" src\util\DBConnection.java
```

**Then Compile All Servlets (include classes in classpath):**
```powershell
javac -d "WebContent\WEB-INF\classes" -cp "WebContent\WEB-INF\classes;WebContent\WEB-INF\lib\*" src\servlet\RegisterServlet.java
javac -d "WebContent\WEB-INF\classes" -cp "WebContent\WEB-INF\classes;WebContent\WEB-INF\lib\*" src\servlet\LoginServlet.java
javac -d "WebContent\WEB-INF\classes" -cp "WebContent\WEB-INF\classes;WebContent\WEB-INF\lib\*" src\servlet\AddBookServlet.java
javac -d "WebContent\WEB-INF\classes" -cp "WebContent\WEB-INF\classes;WebContent\WEB-INF\lib\*" src\servlet\LogoutServlet.java
```

**OR compile all at once (Linux/Mac):**
```bash
javac -d "WebContent/WEB-INF/classes" -cp "WebContent/WEB-INF/lib/*" src/servlet/*.java src/util/*.java
```

### ✅ STEP 4: Deploy to Tomcat

**Option A: Manual Copy (Recommended for beginners)**

**Windows PowerShell:**
```powershell
# Copy entire WebContent to Tomcat
Copy-Item -Path "C:\coding\WT-External\BookStore\WebContent\*" -Destination "C:\apache-tomcat-9.0.117\apache-tomcat-9.0.117\webapps\BookStore" -Recurse -Force
```

**Linux/Mac:**
```bash
# Copy entire WebContent to Tomcat
cp -r ~/coding/WT-External/BookStore/WebContent/* ~/tomcat/webapps/BookStore/
```

**Option B: Using Tomcat Manager (Advanced)**
- Access: http://localhost:8080/manager/html
- Upload WAR file (requires Tomcat configured)

### ✅ STEP 5: Start Tomcat Server

**Windows (Command Prompt):**
```cmd
cd C:\apache-tomcat-9.0.117\apache-tomcat-9.0.117\bin
startup.bat
```

**OR PowerShell:**
```powershell
cd C:\apache-tomcat-9.0.117\apache-tomcat-9.0.117\bin
.\startup.bat
```

**Linux/Mac:**
```bash
cd ~/tomcat/bin
./startup.sh
```

**Wait for message:** "Tomcat started successfully" or "Server startup in XXX ms"

### ✅ STEP 6: Verify Tomcat is Running

**Open Browser:**
```
http://localhost:8080
```

**You should see Tomcat home page**

### ✅ STEP 7: Access the Application

**Open your browser and go to:**
```
http://localhost:8080/BookStore/register.jsp
```

**You're all set! 🎉**

---

## 🧪 Test the Application

### 1. Register a New User
```
Go to: http://localhost:8080/BookStore/register.jsp
Enter:
- Name: Your Name
- Email: your@email.com
- Phone: 9876543210
- Password: password123
Click: Register
Expected: Success message → Redirect to login
```

### 2. Login
```
Go to: http://localhost:8080/BookStore/login.jsp
Enter:
- Email: john@example.com (or your registered email)
- Password: password123
Click: Login
Expected: Redirect to dashboard with welcome message
```

### 3. Add a Book
```
From Dashboard → Click "Add Book"
Enter:
- Book Name: Any book name
- Author: Any author
- Price: 500
Click: Add Book
Expected: Success message → Redirect to dashboard
```

### 4. View Books
```
From Dashboard → Click "View Books"
Expected: See table with all books
```

### 5. Logout
```
From Dashboard → Click "Logout"
Expected: Session cleared → Redirect to login page
```

---

## ⛔ Stop Services

**Stop Tomcat:**

**Windows:**
```cmd
cd C:\apache-tomcat-9.0.117\apache-tomcat-9.0.117\bin
shutdown.bat
```

**Linux/Mac:**
```bash
cd ~/tomcat/bin
./shutdown.sh
```

**Stop MySQL:**

**Windows:**
```cmd
net stop MySQL80
```

**Linux:**
```bash
sudo systemctl stop mysql
```

---

## 🔍 Verify Installation Before Running

**Check Java Installation:**
```powershell
java -version
javac -version
```

**Check MySQL:**
```powershell
mysql --version
```

**Check Tomcat:**
```powershell
cd C:\apache-tomcat-9.0.117\apache-tomcat-9.0.117\bin
catalina version
```

---

## 📋 Quick Command Checklist

```bash
# 1. Start MySQL
mysql (Windows Command Prompt)

# 2. Create database and tables
# Execute SQL from DATABASE_SETUP.sql

# 3. Compile Java files (UTIL first, then SERVLETS)
javac -d "WebContent\WEB-INF\classes" src\util\*.java
javac -d "WebContent\WEB-INF\classes" -cp "WebContent\WEB-INF\classes;WebContent\WEB-INF\lib\*" src\servlet\*.java

# 4. Copy to Tomcat
Copy-Item -Path "WebContent\*" -Destination "C:\apache-tomcat-9.0.117\apache-tomcat-9.0.117\webapps\BookStore" -Recurse -Force

# 5. Start Tomcat
C:\apache-tomcat-9.0.117\apache-tomcat-9.0.117\bin\startup.bat

# 6. Access application
# Open browser: http://localhost:8080/BookStore/register.jsp

# 7. Stop Tomcat (when done)
C:\apache-tomcat-9.0.117\apache-tomcat-9.0.117\bin\shutdown.bat
```

---

## 🆘 If Something Goes Wrong

**Error: "Connection refused"**
```
→ Start MySQL server first
net start MySQL80
```

**Error: "ClassNotFoundException"**
```
→ Check mysql-connector-java.jar exists in WebContent\WEB-INF\lib\
→ Recompile Java files
```

**Error: "404 Page not found"**
```
→ Check BookStore folder in C:\apache-tomcat-9.0.117\apache-tomcat-9.0.117\webapps\
→ Restart Tomcat
→ Clear browser cache (Ctrl+Shift+Delete)
```

**Error: "Table doesn't exist"**
```
→ Run DATABASE_SETUP.sql again
→ Verify database is created: SHOW DATABASES;
```

---

**Now you're ready to run the project! Start with STEP 1 and follow in order.** ✅

