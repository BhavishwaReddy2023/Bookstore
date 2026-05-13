package servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import util.DBConnection;

// Servlet to handle adding new books to database
public class AddBookServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            // Check if user is logged in (session exists)
            HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("username") == null) {
                // User not logged in - redirect to login
                response.sendRedirect("login.jsp");
                return;
            }
            
            // Retrieve book data from addBook.jsp form
            String bookName = request.getParameter("bookName");
            String author = request.getParameter("author");
            String priceStr = request.getParameter("price");
            double price = Double.parseDouble(priceStr);
            
            // Get database connection
            Connection conn = DBConnection.getConnection();
            
            // SQL query to insert book data into books table
            String sql = "INSERT INTO books (book_name, author, price) VALUES (?, ?, ?)";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            
            // Set parameter values
            pstmt.setString(1, bookName);
            pstmt.setString(2, author);
            pstmt.setDouble(3, price);
            
            // Execute insert query
            int result = pstmt.executeUpdate();
            
            if (result > 0) {
                // Book added successfully
                out.println("<script type='text/javascript'>");
                out.println("alert('Book added successfully!');");
                out.println("window.location.href='dashboard.jsp';");
                out.println("</script>");
            } else {
                // Failed to add book
                out.println("<script type='text/javascript'>");
                out.println("alert('Failed to add book!');");
                out.println("window.location.href='addBook.jsp';");
                out.println("</script>");
            }
            
            // Close database resources
            pstmt.close();
            conn.close();
            
        } catch (Exception e) {
            // Handle errors
            out.println("<script type='text/javascript'>");
            out.println("alert('Error: " + e.getMessage() + "');");
            out.println("window.location.href='addBook.jsp';");
            out.println("</script>");
            e.printStackTrace();
        }
    }
}
