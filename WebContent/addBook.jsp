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
    <title>Book Store - Add Book</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <script>
        // JavaScript validation for add book form
        function validateBookForm() {
            var bookName = document.getElementById("bookName").value.trim();
            var author = document.getElementById("author").value.trim();
            var price = document.getElementById("price").value.trim();
            
            // Validate book name
            if (bookName === "") {
                alert("Book name is required!");
                return false;
            }
            
            // Validate author name
            if (author === "") {
                alert("Author name is required!");
                return false;
            }
            
            // Validate price
            if (price === "" || isNaN(price) || price <= 0) {
                alert("Please enter a valid price!");
                return false;
            }
            
            return true;
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Add New Book</h1>
        
        <!-- Add book form -->
        <form action="addbook" method="POST" onsubmit="return validateBookForm()">
            <div class="form-group">
                <label for="bookName">Book Name:</label>
                <input type="text" id="bookName" name="bookName" placeholder="Enter book name" required>
            </div>
            
            <div class="form-group">
                <label for="author">Author:</label>
                <input type="text" id="author" name="author" placeholder="Enter author name" required>
            </div>
            
            <div class="form-group">
                <label for="price">Price:</label>
                <input type="number" id="price" name="price" placeholder="Enter price" step="0.01" min="0" required>
            </div>
            
            <button type="submit" class="btn">Add Book</button>
            <a href="dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
        </form>
    </div>
</body>
</html>
