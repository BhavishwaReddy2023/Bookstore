<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Store - Register</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <script>
        // JavaScript validation function
        function validateForm() {
            // Get form input values
            var name = document.getElementById("name").value.trim();
            var email = document.getElementById("email").value.trim();
            var phone = document.getElementById("phone").value.trim();
            var password = document.getElementById("password").value.trim();
            
            // Validate name field
            if (name === "") {
                alert("Name is required!");
                return false;
            }
            
            // Validate email format using regex
            var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailPattern.test(email)) {
                alert("Please enter a valid email address!");
                return false;
            }
            
            // Validate phone length (must be 10 digits)
            if (phone.length !== 10 || isNaN(phone)) {
                alert("Phone number must be 10 digits!");
                return false;
            }
            
            // Validate password length (minimum 6 characters)
            if (password.length < 6) {
                alert("Password must be at least 6 characters long!");
                return false;
            }
            
            return true; // All validations passed
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>Book Store - User Registration</h1>
        
        <!-- Registration form -->
        <form action="register" method="POST" onsubmit="return validateForm()">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" placeholder="Enter your full name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" placeholder="Enter your email" required>
            </div>
            
            <div class="form-group">
                <label for="phone">Phone:</label>
                <input type="text" id="phone" name="phone" placeholder="Enter 10-digit phone number" required>
            </div>
            
            <div class="form-group">
                <label for="password">Password:</label>
                <input type="password" id="password" name="password" placeholder="Enter password (min 6 characters)" required>
            </div>
            
            <button type="submit" class="btn">Register</button>
        </form>
        
        <p class="link-text">
            Already have an account? <a href="login.jsp">Login here</a>
        </p>
    </div>
</body>
</html>
