-- ============================================================
-- BOOK STORE DATABASE SETUP SCRIPT
-- ============================================================
-- This script creates the database and tables required for
-- the Book Store System web application

-- Create the database named 'bookstore'
CREATE DATABASE IF NOT EXISTS bookstore;

-- Use the database
USE bookstore;

-- ============================================================
-- TABLE 1: USERS TABLE
-- Purpose: Store user registration details
-- ============================================================
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,           -- Unique user ID
    name VARCHAR(100) NOT NULL,                  -- User's full name
    email VARCHAR(100) NOT NULL UNIQUE,          -- User's email (must be unique)
    phone VARCHAR(10) NOT NULL,                  -- User's phone number (10 digits)
    password VARCHAR(100) NOT NULL,              -- User's password (hashed in production)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP  -- Registration date
);

-- ============================================================
-- TABLE 2: BOOKS TABLE
-- Purpose: Store book details in the store
-- ============================================================
CREATE TABLE IF NOT EXISTS books (
    id INT PRIMARY KEY AUTO_INCREMENT,           -- Unique book ID
    book_name VARCHAR(200) NOT NULL,             -- Name of the book
    author VARCHAR(100) NOT NULL,                -- Author of the book
    price DECIMAL(10, 2) NOT NULL,               -- Price of the book
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP  -- Date when book was added
);

-- ============================================================
-- SAMPLE DATA (Optional - for testing)
-- ============================================================

-- Insert sample users
INSERT INTO users (name, email, phone, password) VALUES 
('John Doe', 'john@example.com', '9876543210', 'password123'),
('Jane Smith', 'jane@example.com', '9988776655', 'password123');

-- Insert sample books
INSERT INTO books (book_name, author, price) VALUES 
('Java Programming', 'Herbert Schildt', 500.00),
('The Great Gatsby', 'F. Scott Fitzgerald', 350.00),
('To Kill a Mockingbird', 'Harper Lee', 400.00),
('1984', 'George Orwell', 450.00);

-- ============================================================
-- VERIFY TABLES
-- ============================================================
-- Show all tables
SHOW TABLES;

-- Show users table structure
DESCRIBE users;

-- Show books table structure
DESCRIBE books;

-- Display inserted data
SELECT * FROM users;
SELECT * FROM books;
