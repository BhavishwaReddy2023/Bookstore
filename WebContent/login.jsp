<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Store - Login</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <script>
        // JavaScript validation for login form
        function validateLoginForm() {
            var email = document.getElementById("email").value.trim();
            var password = document.getElementById("password").value.trim();
            
            // Validate email field
            if (email === "") {
                alert("Email is required!");
                return false;
            }
            
            // Validate email format
            var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailPattern.test(email)) {
                alert("Please enter a valid email address!");
                return false;
            }
            
            // Validate password field
            if (password === "") {
                alert("Password is required!");
                return false;
            }
            
            return true;
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Book Store - User Login</h1>
        
        <!-- Login form -->
        <form action="login" method="POST" onsubmit="return validateLoginForm()">
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" placeholder="Enter your email" required>
            </div>
            
            <div class="form-group">
                <label for="password">Password:</label>
                <input type="password" id="password" name="password" placeholder="Enter your password" required>
            </div>
            
            <button type="submit" class="btn">Login</button>
        </form>
        
        <p class="link-text">
            Don't have an account? <a href="register.jsp">Register here</a>
        </p>
    </div>
</body>
</html>
