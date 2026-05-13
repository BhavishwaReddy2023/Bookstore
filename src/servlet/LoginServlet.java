package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import util.DBConnection;

// Servlet to handle user login and session management
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            // Retrieve login credentials from login.jsp
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            
            // Get database connection
            Connection conn = DBConnection.getConnection();
            
            // SQL query to find user by email and password
            String sql = "SELECT * FROM users WHERE email = ? AND password = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            
            // Set parameter values
            pstmt.setString(1, email);
            pstmt.setString(2, password);
            
            // Execute query
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                // User found - create session
                HttpSession session = request.getSession();
                
                // Store user information in session
                session.setAttribute("username", rs.getString("name"));
                session.setAttribute("userId", rs.getInt("id"));
                session.setMaxInactiveInterval(30 * 60); // Session timeout: 30 minutes
                
                // Redirect to dashboard
                response.sendRedirect("dashboard.jsp");
            } else {
                // User not found - invalid credentials
                out.println("<script type='text/javascript'>");
                out.println("alert('Invalid Email or Password!');");
                out.println("window.location.href='login.jsp';");
                out.println("</script>");
            }
            
            // Close database resources
            rs.close();
            pstmt.close();
            conn.close();
            
        } catch (Exception e) {
            // Handle errors
            String errorMsg = e.getMessage();
            if (errorMsg != null) {
                errorMsg = errorMsg.replace("'", "\\\'")
                                   .replace("\\", "\\\\");
            } else {
                errorMsg = "An error occurred during login";
            }
            out.println("<script type='text/javascript'>");
            out.println("alert('Error: " + errorMsg + "');");
            out.println("window.location.href='login.jsp';");
            out.println("</script>");
            e.printStackTrace();
        }
    }
}
