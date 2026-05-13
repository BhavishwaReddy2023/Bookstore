# Book Store System - Implementation Notes for Viva

## 📌 Project Summary

**Domain:** Book Store Management System  
**Tech Stack:** Java Servlets, JSP, JDBC, MySQL, Tomcat  
**Architecture:** Simple Servlet-JSP pattern (MVC-like)  
**Database:** MySQL with 2 tables (users, books)

---

## 🎯 Core Features Explained

### 1. User Registration
- **File:** RegisterServlet.java + register.jsp
- **Flow:**
  1. User fills form (Name, Email, Phone, Password)
  2. register.jsp validates via JavaScript
  3. Form submits to RegisterServlet (/register)
  4. Servlet validates again and inserts into users table
  5. Success → Redirect to login.jsp

**Key Points:**
- Email must be UNIQUE in database
- Password stored as plain text (use hashing in production)
- PreparedStatement prevents SQL injection

---

### 2. User Login & Session
- **File:** LoginServlet.java + login.jsp
- **Flow:**
  1. User enters email and password
  2. LoginServlet queries users table
  3. If match found → Create session
  4. Store username in session.setAttribute("username", name)
  5. Redirect to dashboard.jsp

**Key Points:**
- Session timeout: 30 minutes
- Session stored on server
- JSESSIONID cookie identifies the session
- Subsequent pages check if session exists

---

### 3. Dashboard
- **File:** dashboard.jsp
- **Purpose:** 
  - Welcome page after login
  - Provides navigation links
  - Shows username from session

**Security Check:**
```java
String username = (String) session.getAttribute("username");
if (username == null) {
    response.sendRedirect("login.jsp"); // Redirect if not logged in
}
```

---

### 4. Add Book
- **File:** AddBookServlet.java + addBook.jsp
- **Flow:**
  1. Only logged-in users can access
  2. User enters Book Name, Author, Price
  3. JavaScript validates (non-empty, valid price)
  4. AddBookServlet inserts into books table
  5. Success → Redirect to dashboard

**Database Query:**
```sql
INSERT INTO books (book_name, author, price) VALUES (?, ?, ?)
```

---

### 5. View Books
- **File:** viewBooks.jsp
- **Purpose:**
  - Fetch all books from database
  - Display in HTML table format

**Key Points:**
- Uses JSP scriptlets (<% %>) for database query
- No separate servlet needed (simple query)
- Results displayed using while loop

---

### 6. Logout
- **File:** LogoutServlet.java
- **Purpose:**
  - Invalidate session
  - Redirect to login.jsp

**Code:**
```java
session.invalidate(); // Destroy session
response.sendRedirect("login.jsp");
```

---

## 🔐 Security Features

1. **JavaScript Validation:**
   - Prevents empty/invalid data submission
   - Email format check
   - Phone length validation
   - Password length check

2. **Server-side Validation:**
   - Double-check in servlets
   - Database constraints (UNIQUE email)

3. **SQL Injection Prevention:**
   - Uses PreparedStatement
   - Parameter binding with `?` placeholders

4. **Session Security:**
   - Session timeout (30 minutes)
   - Automatic redirect for unlogged users
   - Session invalidation on logout

---

## 📊 Database Schema

### users table:
```
id (INT, PK, AI)
name (VARCHAR 100)
email (VARCHAR 100, UNIQUE)
phone (VARCHAR 10)
password (VARCHAR 100)
created_at (TIMESTAMP)
```

### books table:
```
id (INT, PK, AI)
book_name (VARCHAR 200)
author (VARCHAR 100)
price (DECIMAL 10,2)
created_at (TIMESTAMP)
```

---

## 🔗 Servlet Mappings (web.xml)

```xml
/register  → RegisterServlet
/login     → LoginServlet
/addbook   → AddBookServlet
/logout    → LogoutServlet
```

---

## 🧪 Testing Checklist

- [ ] Start MySQL server
- [ ] Deploy project on Tomcat
- [ ] Register new user
- [ ] Login with registered credentials
- [ ] Add multiple books
- [ ] View all books
- [ ] Logout and verify redirect to login
- [ ] Try accessing dashboard without login (should redirect)
- [ ] Check session timeout functionality

---

## 💡 Important Code Patterns

### Pattern 1: Check Login Status
```java
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
```

### Pattern 2: Database Query in Servlet
```java
Connection conn = DBConnection.getConnection();
String sql = "SELECT * FROM users WHERE email=? AND password=?";
PreparedStatement pstmt = conn.prepareStatement(sql);
pstmt.setString(1, email);
pstmt.setString(2, password);
ResultSet rs = pstmt.executeQuery();
```

### Pattern 3: Database Insert
```java
String sql = "INSERT INTO books (book_name, author, price) VALUES (?, ?, ?)";
PreparedStatement pstmt = conn.prepareStatement(sql);
pstmt.setString(1, bookName);
pstmt.setString(2, author);
pstmt.setDouble(3, price);
int result = pstmt.executeUpdate();
```

### Pattern 4: Session Creation
```java
HttpSession session = request.getSession();
session.setAttribute("username", username);
session.setMaxInactiveInterval(30 * 60); // 30 minutes
```

---

## 🎓 Viva Answers (Expanded)

### Q: What is MVC architecture?
**A:** MVC = Model-View-Controller
- **Model:** Database (MySQL)
- **View:** JSP pages (presentation)
- **Controller:** Servlets (business logic)

In our project:
- Servlets = Controllers (process requests)
- JSP = Views (display data)
- Database = Model (store data)

---

### Q: How does form validation work?
**A:** Two-level validation:
1. **Client-side:** JavaScript validates before form submission
2. **Server-side:** Servlet validates again after receiving data

Why two levels?
- JavaScript: User feedback, reduce server load
- Servlet: Security (users can bypass JavaScript)

---

### Q: What happens if session expires?
**A:** 
- Session has timeout (30 minutes)
- If inactive for 30 minutes, session is destroyed
- Next request: session.getAttribute() returns null
- User redirected to login.jsp
- User must login again

---

### Q: How is password security handled?
**A:** In this project:
- Passwords stored as plain text (for learning)
- In production: Use hashing (bcrypt, SHA-256)
- Use HTTPS for data transmission
- Never store plain passwords in database

---

### Q: What is the difference between GET and POST?
**A:**
- **GET:** Data in URL, less secure, limited size, visible in address bar
  - Used for: Fetching data (links, searches)
  - Example: /search?keyword=java

- **POST:** Data in request body, more secure, larger payload, hidden
  - Used for: Submitting forms (registration, login)
  - Example: Form submission to /login

Our project uses POST for all forms.

---

### Q: How does JDBC connection pooling work?
**A:**
- **Without pooling:** New connection created for each request (slow)
- **With pooling:** Reuse connections from pool (fast)
- Our project: Simple approach (creates new connection each time)
- Production: Use HikariCP, Tomcat Connection Pool, C3P0

---

### Q: What are the advantages of using PreparedStatement?
**A:**
1. **Prevents SQL Injection:** Parameters separated from SQL
   ```sql
   -- SQL Injection attack: admin'--
   -- With PreparedStatement: treats as literal string, safe
   ```
2. **Better Performance:** SQL parsed once, executed multiple times
3. **Automatic Escaping:** Handles special characters
4. **Safer Code:** Fewer bugs

---

## 🚀 Deployment Checklist

**Before deployment:**
- [ ] All Java files compiled without errors
- [ ] MySQL database created with tables
- [ ] MySQL JDBC driver in WEB-INF/lib/
- [ ] web.xml has correct servlet mappings
- [ ] DBConnection.java has correct DB credentials
- [ ] All JSP files in WebContent/
- [ ] CSS file properly linked in JSP pages

**After deployment:**
- [ ] Tomcat started successfully
- [ ] Application accessible at localhost:8080/BookStore
- [ ] All pages load without errors
- [ ] Forms submit and work correctly
- [ ] Database operations successful

---

## 📝 Code Quality Notes

**What's good about this code:**
✅ Simple and easy to understand  
✅ Proper session management  
✅ Prepared statements for SQL safety  
✅ Validation on both client and server  
✅ Clear separation of concerns (Servlet vs JSP)  
✅ Comments for code understanding  

**What could be improved:**
- Use connection pooling for performance
- Hash passwords instead of storing plain text
- Add more error handling
- Use ORM (Hibernate/JPA) instead of raw JDBC
- Implement logging
- Add unit tests
- Use framework (Spring Boot) for larger projects

**But for beginners:** This is perfect! It teaches fundamental concepts.

---

**Remember:** Understanding the basics is more important than using advanced frameworks. Master these concepts, then move to Spring Boot, Hibernate, etc.

