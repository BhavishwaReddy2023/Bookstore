# 📚 Book Store System - Complete Project

## Overview
A beginner-friendly **Book Store Management System** built with pure Java Servlets, JSP, JDBC, and MySQL. Perfect for learning web application development concepts.

## 🎯 Features
- ✅ User Registration with form validation
- ✅ User Login with session management
- ✅ Add Books to database
- ✅ View all books
- ✅ Secure logout
- ✅ Session-based authentication

## 🏗️ Technology Stack
- **Backend:** Java Servlets + JSP
- **Database:** MySQL 5.7+
- **Server:** Apache Tomcat 9.0+
- **Frontend:** HTML, CSS, JavaScript
- **Driver:** JDBC (mysql-connector-java)

## 📂 Project Structure
```
BookStore/
├── WebContent/
│   ├── *.jsp (5 JSP files)
│   ├── style.css
│   └── WEB-INF/web.xml
├── src/
│   ├── servlet/ (4 Servlets)
│   └── util/ (1 Utility class)
├── DATABASE_SETUP.sql
├── SETUP_GUIDE.md
├── VIVA_GUIDE.md
└── QUICK_REFERENCE.md
```

## 🚀 Quick Start

### Prerequisites
- Java JDK 8+
- MySQL Server
- Apache Tomcat
- VS Code (optional)
- MySQL JDBC Driver

### Setup Steps
1. Run `DATABASE_SETUP.sql` in MySQL
2. Download MySQL JDBC driver to `WebContent/WEB-INF/lib/`
3. Configure Tomcat
4. Deploy project
5. Access at `http://localhost:8080/BookStore/register.jsp`

**Detailed guide:** See `SETUP_GUIDE.md`

## 📖 Documentation Files
| File | Content |
|------|---------|
| [SETUP_GUIDE.md](SETUP_GUIDE.md) | Complete installation & configuration |
| [VIVA_GUIDE.md](VIVA_GUIDE.md) | Interview questions & answers |
| [QUICK_REFERENCE.md](QUICK_REFERENCE.md) | Quick lookup & cheat sheet |
| [DATABASE_SETUP.sql](DATABASE_SETUP.sql) | SQL table creation queries |

## 🔐 Security Features
- ✅ JavaScript form validation
- ✅ Server-side validation
- ✅ SQL injection prevention (PreparedStatement)
- ✅ Session-based authentication
- ✅ Automatic redirect for unauthorized access

## 💡 Code Quality
- ✅ Well-commented code
- ✅ Clear variable naming
- ✅ Proper error handling
- ✅ Beginner-friendly structure
- ✅ No frameworks/complexity

## 🎓 Learning Outcomes
After completing this project, you'll understand:
- Java Servlets & HTTP request handling
- JSP & template rendering
- JDBC & database operations
- Session management
- Form validation (client & server)
- Basic web application architecture

## 📝 Test Cases
| Feature | Input | Expected Output |
|---------|-------|-----------------|
| Register | Valid data | Success message, redirect to login |
| Login | Valid credentials | Session created, redirect to dashboard |
| Add Book | Book details | Book added, success message |
| View Books | N/A | Display all books in table |
| Logout | Click logout | Session cleared, redirect to login |

## ⚠️ Important Notes
- MySQL must be running before accessing application
- Default password field stores plain text (use hashing in production)
- Session timeout: 30 minutes
- Database name: `bookstore`
- Tomcat default port: 8080

## 🆘 Troubleshooting
See [QUICK_REFERENCE.md](QUICK_REFERENCE.md) for common errors and solutions.

## 🎯 Next Steps After Learning
1. Add password hashing (bcrypt)
2. Implement connection pooling
3. Add input sanitization
4. Migrate to Spring Boot
5. Add unit tests (JUnit)
6. Deploy to cloud (AWS, Heroku)

## 📞 Common Questions
**Q: Do I need Spring Boot?**  
A: No! This project deliberately avoids frameworks to teach fundamentals.

**Q: Is this production-ready?**  
A: No. Use frameworks for production. This is for learning.

**Q: Can I use different database?**  
A: Yes, but you'll need to adjust JDBC URL and driver.

---

**Status:** ✅ Complete & Ready to Deploy

**Last Updated:** May 2026

**License:** Free to use for educational purposes

