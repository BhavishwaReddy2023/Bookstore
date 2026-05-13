package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import util.DBConnection;

// Servlet to handle user registration
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            // Retrieve form data from register.jsp
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String password = request.getParameter("password");
            
            // Get database connection
            Connection conn = DBConnection.getConnection();
            
            // SQL query to insert user data into users table
            String sql = "INSERT INTO users (name, email, phone, password) VALUES (?, ?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            
            // Set parameter values (prevents SQL injection)
            pstmt.setString(1, name);
            pstmt.setString(2, email);
            pstmt.setString(3, phone);
            pstmt.setString(4, password);
            
            // Execute insert query
            int result = pstmt.executeUpdate();
            
            if (result > 0) {
                // Registration successful - redirect to login page
                out.println("<script type='text/javascript'>");
                out.println("alert('Registration successful! Please login.');");
                out.println("window.location.href='login.jsp';");
                out.println("</script>");
            } else {
                // Registration failed
                out.println("<script type='text/javascript'>");
                out.println("alert('Registration failed! Please try again.');");
                out.println("window.location.href='register.jsp';");
                out.println("</script>");
            }
            
            // Close database resources
            pstmt.close();
            conn.close();
            
        } catch (Exception e) {
            // Handle errors
            String errorMsg = e.getMessage();
            if (errorMsg != null) {
                errorMsg = errorMsg.replace("'", "\\\'")
                                   .replace("\\", "\\\\");
            } else {
                errorMsg = "An error occurred during registration";
            }
            out.println("<script type='text/javascript'>");
            out.println("alert('Error: " + errorMsg + "');");
            out.println("window.location.href='register.jsp';");
            out.println("</script>");
            e.printStackTrace();
        }
    }
}
