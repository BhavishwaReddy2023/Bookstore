<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>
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
    <title>Book Store - View Books</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <div class="container">
        <h1>Available Books</h1>
        
        <%
            // Try to fetch books from database
            try {
                Connection conn = DBConnection.getConnection();
                String sql = "SELECT id, book_name, author, price FROM books";
                PreparedStatement pstmt = conn.prepareStatement(sql);
                ResultSet rs = pstmt.executeQuery();
                
                // Check if books exist
                if (!rs.isBeforeFirst()) {
                    out.println("<p>No books available in the store.</p>");
                } else {
        %>
        <!-- Display books in table format -->
        <table border="1">
            <tr>
                <th>Book ID</th>
                <th>Book Name</th>
                <th>Author</th>
                <th>Price (Rs.)</th>
            </tr>
        <%
                    // Loop through all books and display in table rows
                    while (rs.next()) {
                        int id = rs.getInt("id");
                        String bookName = rs.getString("book_name");
                        String author = rs.getString("author");
                        double price = rs.getDouble("price");
        %>
            <tr>
                <td><%= id %></td>
                <td><%= bookName %></td>
                <td><%= author %></td>
                <td><%= price %></td>
            </tr>
        <%
                    }
        %>
        </table>
        <%
                }
                rs.close();
                pstmt.close();
                conn.close();
            } catch (Exception e) {
                out.println("<p style='color: red;'>Error: " + e.getMessage() + "</p>");
                e.printStackTrace();
            }
        %>
        
        <br>
        <a href="dashboard.jsp" class="btn">Back to Dashboard</a>
    </div>
</body>
</html>
