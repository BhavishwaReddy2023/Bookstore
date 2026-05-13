<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // Check if user is logged in
    String username = (String) session.getAttribute("username");
    
    // If not logged in, redirect to login page
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Store - Dashboard</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <div class="container">
        <!-- Welcome message -->
        <h1>Welcome, <%= username %>!</h1>
        <p>You are successfully logged in to Book Store System.</p>
        
        <!-- Navigation menu -->
        <div class="menu">
            <h2>Dashboard</h2>
            <ul>
                <li><a href="addBook.jsp" class="menu-link">Add Book</a></li>
                <li><a href="viewBooks.jsp" class="menu-link">View Books</a></li>
                <li><a href="logout" class="menu-link logout-link">Logout</a></li>
            </ul>
        </div>
    </div>
</body>
</html>
