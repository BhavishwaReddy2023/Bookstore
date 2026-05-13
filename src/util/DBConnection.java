package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

// Utility class to handle database connections using JDBC
public class DBConnection {
    // Database configuration constants
    private static final String DB_URL = "jdbc:mysql://localhost:3306/bookstore";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root"; // Change if you set MySQL password
    private static final String DB_DRIVER = "com.mysql.cj.jdbc.Driver";

    // Static block to load MySQL driver
    static {
        try {
            Class.forName(DB_DRIVER);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    // Method to establish and return database connection
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
    }
}
